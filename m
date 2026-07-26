From: "naif-alsaleh" <naif-alsaleh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-x11 595.71.05 on release-26.05 ships an empty nvidia-dbus.conf, breaking dbus-broker (unbootable)
Date: Sun, 26 Jul 2026 14:16:11 +0000
Message-ID: <545966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545966
X-GitHub-Login: naif-alsaleh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On `release-26.05`, the **`bin`** output of `linuxPackages.nvidiaPackages.production` (nvidia-x11 **595.71.05**, which is also `.stable` on x86_64) ships a **0-byte** `share/dbus-1/system.d/nvidia-dbus.conf`.

`dbus-broker` (the default D-Bus implementation on NixOS) treats an empty policy file as a fatal parse error:
```
dbus-broker-launch: Invalid XML in /nix/store/…-system-path/share/dbus-1/system.d/nvidia-dbus.conf +1: no element found
dbus-broker-launch: Exiting due to fatal error: -131
systemd: dbus-broker.service: Main process exited, code=exited, status=1/FAILURE
systemd: dbus-broker.service: Start request repeated too quickly.
```
The system D-Bus never starts, so `systemd-logind` ("User Login Management"), `systemd-machined` ("Virtual Machine and Container Registration Service"), `NetworkManager`, `wpa_supplicant`, `avahi`, `bluetooth`, etc. all fail their dbus dependency, and the machine is **unbootable** — boot aborts after ~13 s and the display manager never comes up.

### Steps to reproduce

Build the driver's `bin` output on `release-26.05` and inspect the file:
```console
$ nix build --no-link --print-out-paths \
    'github:NixOS/nixpkgs/release-26.05#linuxPackages.nvidiaPackages.production.bin'
/nix/store/…-nvidia-x11-595.71.05-bin

$ stat -c%s /nix/store/…-nvidia-x11-595.71.05-bin/share/dbus-1/system.d/nvidia-dbus.conf
0
```
The file is empty. `cache.nixos.org` serves this same empty output, so it is not a local build fluke.

### Regression range (bisected)

The `bin` output flips from a valid 216-byte policy file to 0 bytes at a single merge on `release-26.05`:

| release-26.05 rev | `nvidia-dbus.conf` |
| --- | --- |
| `fc51889f8` (parent) | **216 bytes** ✓ |
| `654d6c316` — *staging-next-26.05 iteration 2 - 2026-07-08* (#538950) | **0 bytes** ✗ |

nvidia-x11's own files (`default.nix`, `builder.sh`) are **unchanged** across this merge. `nix-diff` of the two `.drv`s shows the only differences are in the **stdenv/toolchain**: the bootstrap chain is rebuilt (`gcc-15.2.0`, `glibc-2.42`, binutils, `gnugrep-static`, both bootstrap stdenv stages), plus `openssl 3.6.2 → 3.6.3`, `libarchive 3.8.7 → 3.8.8`, `jq 1.8.1 → 1.8.2`, `curl 8.20.0 → 8.21.0`.

In other words: the toolchain bump forced nvidia-x11 to rebuild, and the rebuilt output extracts an **empty** `nvidia-dbus.conf`. The upstream installer `NVIDIA-Linux-x86_64-595.71.05.run` is a fixed-output derivation (identical `sha256` in both builds), so the source payload is unchanged — the empty file appears during the package's unpack/install under the new toolchain.

### Contributing packaging bug

`pkgs/os-specific/linux/nvidia-x11/builder.sh` installs the file if it merely *exists*, not if it is *non-empty*:
```sh
# builder.sh:193
if [ -e "nvidia-dbus.conf" ]; then
    install -Dm644 nvidia-dbus.conf $bin/share/dbus-1/system.d/nvidia-dbus.conf
```
So an empty extraction is shipped verbatim instead of being caught at build time.

### Suggested fix

Two independent hardening steps:

1. Guard the install on a **non-empty** file, so a bad extraction fails loudly instead of shipping an empty policy file that bricks `dbus-broker`:
   ```sh
   if [ -s "nvidia-dbus.conf" ]; then
       install -Dm644 nvidia-dbus.conf $bin/share/dbus-1/system.d/nvidia-dbus.conf
   else
       echo "nvidia-dbus.conf is missing or empty after unpack" >&2
       exit 1
   fi
   ```
2. Investigate **why** the unpack of `NVIDIA-Linux-x86_64-595.71.05.run` yields an empty `nvidia-dbus.conf` under the post-#538950 toolchain (the `.run` payload itself is unchanged).

### Impact

Anyone on `release-26.05` using the proprietary NVIDIA driver (`stable` / `production`) with `dbus-broker` gets an unbootable system on their next `nixos-rebuild`. Because the empty output is cached, a plain rebuild reproduces it deterministically.

### Local workaround (self-healing)

Restores the policy file only when the shipped one is empty, so it becomes a no-op once this is fixed:
```nix
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.stable.overrideAttrs (old: {
  postFixup = (old.postFixup or "") + ''
    f="$bin/share/dbus-1/system.d/nvidia-dbus.conf"
    if [ -e "$f" ] && [ ! -s "$f" ]; then
      cat > "$f" <<'EOF'
<busconfig>
  <type>system</type>
  <policy user="root">
    <allow own="nvidia.powerd.server"/>
  </policy>
  <policy context="default">
    <allow send_destination="nvidia.powerd.server"/>
  </policy>
</busconfig>
EOF
    fi
  '';
});
```
### Notify maintainers

cc @Kiskae @edwtjo

### Metadata

- release-26.05
- `linuxPackages.nvidiaPackages.production` / `.stable` = nvidia-x11 595.71.05
- x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545966
