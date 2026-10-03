From: "TimSeyschab" <TimSeyschab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 6.18.49: reproducible kernel BUG at fs/namei.c:844 (try_to_unlazy) under Nix load on bare-metal NixOS
Date: Sat, 03 Oct 2026 20:17:53 +0000
Message-ID: <560549.c5973099976@nixpkgs.nixlore.dev>
In-Reply-To: <560549@nixpkgs.nixlore.dev>
References: <560549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560549#issuecomment-5973099976
X-GitHub-Login: TimSeyschab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this report after further diagnostics. The evidence now strongly points to a hardware fault associated with one physical CPU core, and no NixOS/nixpkgs or Linux regression has been established. My earlier conclusion that pinning Linux 6.12 fixed the problem was premature: the failure is intermittent, and subsequent crashes also occurred on 6.12.

### Diagnostic results

- Intel Core i9-14900KF, Intel Default Settings, no CPU overclocking or undervolting. XMP, DDR5 Auto Booster and Dynamic Memory Boost were disabled.
- Three complete offline Memtest passes reported no errors. NVMe SMART, Btrfs device error counters and the NVMe short self-test provided no evidence of a media defect. These checks do not exclude every hardware fault.
- On a fresh Linux 6.6.157 boot without NVIDIA/nouveau and with kernel taint 0, a Python RAM/compression probe produced corrupt output on logical CPU 9; another run segfaulted in libpython. Control CPUs passed.
- An independent native C/zlib probe reproduced corrupt compressed data on CPU 9, with unchanged input. In a repeat failure after about 7 seconds, the same process immediately produced the correct result on CPU 0 using the same memory buffers.
- A sequential scan of all 32 logical CPUs found CPU 9 failing; the other 31 passed their 15-second test windows. CPUs 8 and 9 were verified as SMT siblings of the same physical P-core (core_id 16), so both were taken offline.
- All 30 remaining logical CPUs then passed an additional 60-second simultaneous compression/decompression verification test.

These results strongly implicate core-dependent hardware instability. CPU versus motherboard, power delivery or memory controller has not been conclusively separated by a known-good hardware swap. Short passing tests are not a guarantee of long-term stability.

### Temporary CPU-offlining script

This is specific to this machine's CPU numbering. Verify the topology on any other machine; do not assume that CPUs 8/9 identify the same physical core elsewhere.

Save as `disable-suspect-core.sh` and run with `sudo bash disable-suspect-core.sh`:

```bash
#!/usr/bin/env bash
set -euo pipefail

[[ $(id -u) == 0 ]] || { echo "Run with sudo." >&2; exit 1; }
[[ $(cat /sys/devices/system/cpu/present) == 0-31 ]] &&
  [[ $(cat /proc/cpuinfo) == *i9-14900KF* ]] ||
  { echo "Unexpected hardware; refusing." >&2; exit 1; }

for cpu in 8 9; do
  echo 0 > "/sys/devices/system/cpu/cpu$cpu/online"
done
cat /sys/devices/system/cpu/online
# Expected on this machine: 0-7,10-31
```

This script applies to the current boot. To keep the workaround across reboots, the following is now in my NixOS configuration. Linux starts with CPU 0 only; before systemd starts, the other CPUs are enabled except 8/9:

```nix
boot.kernelParams = [ "maxcpus=1" ];
boot.postBootCommands = ''
  if [[ "$(cat /sys/devices/system/cpu/present)" != "0-31" ]] ||
     [[ "$(cat /proc/cpuinfo)" != *"i9-14900KF"* ]]; then
    echo "CPU workaround: unexpected hardware; retaining boot CPU only." >&2
  else
    for cpu in 8 9; do
      echo 0 > /sys/devices/system/cpu/cpu$cpu/online
    done
    for online in /sys/devices/system/cpu/cpu[0-9]*/online; do
      case "$online" in
        */cpu8/online|*/cpu9/online) continue ;;
      esac
      echo 1 > "$online"
    done
    echo "CPU workaround: online CPUs $(cat /sys/devices/system/cpu/online)"
  fi
'';
```

The numbering must be rechecked after BIOS/topology changes; remove this workaround after replacing the CPU. This is an operating-system workaround, not a hardware repair.

The explicit 6.12 kernel pin has been removed. The machine has now rebooted into the NixOS default Linux 6.18.54 with NVIDIA enabled, and CPUs 8/9 remain offline. The system has behaved better so far, but long-term stability is still being observed. Closing this issue because the current evidence does not support tracking it as a nixpkgs/kernel regression. Thanks.
