From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 26.06 -> 26.09
Date: Fri, 25 Sep 2026 11:31:38 +0000
Message-ID: <566767.c5831677001@nixpkgs.nixlore.dev>
In-Reply-To: <566767@nixpkgs.nixlore.dev>
References: <566767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566767#issuecomment-5831677001
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested on real hardware, together with coreboot tag `26.09` and MrChromebox's edk2 fork tag `26.09.1`

built
```text
/nix/store/aa9vkx0l72mhbvz8xqjprf3gx28il3w0-coreboot-vp4670-8b0e34f
```
via
```shell
nix build 'git+https://codeberg.org/mateidibu/coreboot-flake?ref=refs/
heads/coreboot-26.09&rev=750023c34d4a9ce763caddd8326c0b004f58a094#vp4670'
```

```shellsession
[root@vp4670:~]# cbmem -c -1 | head

[NOTE ]  coreboot-/nix/store/aa9vkx0l72mhbvz8xqjprf3gx28il3w0-coreboot-vp4670-8b0e34f-mateidibu-flake Thu Jan 01 00:00:00 UTC 1970 x86_32 bootblock starting (log level: 7)...
[DEBUG]  CPU: Intel(R) Core(TM) i7-10810U CPU @ 1.10GHz
[DEBUG]  CPU: ID a0660, Cometlake-U A0 (6+2), ucode: 00000101
[DEBUG]  CPU: AES supported, TXT supported, VT supported
[DEBUG]  MCH: device id 9b51 (rev 00) is CometLake-U (6+2)
[DEBUG]  PCH: device id 0284 (rev 00) is Cometlake-U Premium
[DEBUG]  IGD: device id 9bca (rev 04) is CometLake ULT GT2
[DEBUG]  Starting cbfs_boot_device
[INFO ]  CBFS: Found 'fallback/romstage' @0x49d40 size 0x12888 in mcache @0xfef2148c

[root@vp4670:~]# cbmem -c -1 | tail
[DEBUG]    Entry Point 0x008021de
[DEBUG]  BS: BS_PAYLOAD_LOAD run times (exec / console): 296 / 68 ms
[DEBUG]  Finalizing chipset.
[DEBUG]  apm_control: Finalizing SMM.
[DEBUG]  APMC done.
[DEBUG]  No CMOS option 'disable_heci1_at_pre_boot'.
[INFO ]  Disabling Heci using PMC IPC
[DEBUG]  BS: BS_PAYLOAD_LOAD exit times (exec / console): 4 / 21 ms
[DEBUG]  mp_park_aps done after 0 msecs.
[DEBUG]  Jumping to boot code at 0x008021de(0x99886000)
```
