From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/hyperv-guest: add GPU-PV (dxgkrnl) support
Date: Mon, 23 Mar 2026 15:46:09 +0000
Message-ID: <502687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502687
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add support for Hyper-V GPU paravirtualization (GPU-PV) on NixOS guests.

[GPU-PV](https://learn.microsoft.com/en-us/windows-hardware/drivers/display/gpu-paravirtualization) allows a Hyper-V guest to access the host's GPU via VMBus, enabling GPU compute workloads (e.g., CUDA/PyTorch) without PCIe passthrough. This is the same mechanism WSL2 uses for GPU access, but running on a standard Linux distribution rather than the WSL2 kernel.

The new option `virtualisation.hypervGuest.dxgkrnl.enable` builds and loads the [dxgkrnl](https://github.com/microsoft/WSL2-Linux-Kernel/tree/linux-msft-wsl-6.6.y/drivers/hv/dxgkrnl) out-of-tree kernel module, which exposes `/dev/dxg` for GPU access. Compatibility patches from [staralt/dxgkrnl-dkms](https://github.com/staralt/dxgkrnl-dkms) add the GPU-PV VMBus channel GUIDs (absent from the upstream WSL2 source, which relies on in-tree registration) and fix API changes for kernels >= 6.6.

### Usage
```nix
{
  virtualisation.hypervGuest.enable = true;
  virtualisation.hypervGuest.dxgkrnl.enable = true;
  # /dev/dxg is owned by the video group
  users.users.myuser.extraGroups = [ "video" ];
}
```
### Host setup

The host VM needs a GPU partition adapter with all four resource types configured:
```powershell
Add-VMGpuPartitionAdapter -VMName "YourVM" `
    -MinPartitionVRAM    1          -MaxPartitionVRAM    1000000000 -OptimalPartitionVRAM    1000000000 `
    -MinPartitionEncode  0          -MaxPartitionEncode  1000000000 -OptimalPartitionEncode  1000000000 `
    -MinPartitionDecode  0          -MaxPartitionDecode  1000000000 -OptimalPartitionDecode  1000000000 `
    -MinPartitionCompute 0          -MaxPartitionCompute 1000000000 -OptimalPartitionCompute 1000000000
```
### Copying driver files from the host

Userspace driver files (vendor-specific `.so`/`.bin`) cannot be redistributed and must be copied from the Windows host. The CUDA driver stack uses a two-tier loading architecture:

1. **Stub/dispatcher libraries** in `/usr/lib/wsl/lib/` — enumerate GPU adapters via `/dev/dxg` ioctls, then load the real driver
2. **Real driver files** in `/usr/lib/wsl/drivers/<driver-store-name>/` — the actual GPU driver implementation

Both sets of files are needed. Without the real driver, `cuInit` returns error 100; without `libnvdxgdmal.so.1`, error 500; without `nvcubins.bin`, a segfault.

#### Source directories on the Windows host

| Guest path | Host source | Contents |
|---|---|---|
| `/usr/lib/wsl/lib/` | `C:\Windows\System32\lxss\lib\` | NVIDIA stub libraries (~20 files) |
| `/usr/lib/wsl/lib/` | `C:\Program Files\WSL\lib\` | `libdxcore.so`, `libd3d12.so`, `libd3d12core.so` (from WSL installation, or extractable from [WSL GitHub releases](https://github.com/microsoft/WSL/releases) MSIX bundle) |
| `/usr/lib/wsl/drivers/<name>/` | `C:\Windows\System32\DriverStore\FileRepository\<name>\` | Real driver `.so` and `.bin` files (~22 files, ~1.1 GB). `gsp_*.bin` can be skipped. |

The `<name>` is the driver store directory (e.g., `nv_dispsi.inf_amd64_adf52f3aa9d98326`). Find it with:
```powershell
Get-ChildItem 'C:\Windows\System32\DriverStore\FileRepository\nv_disp*.inf_amd64_*'
```
#### Copy via SCP from the host (elevated PowerShell)
```powershell
$Guest = "root@<guest-ip>"
$Key = "$env:USERPROFILE\.ssh\id_ed25519"
$DSName = "nv_dispsi.inf_amd64_adf52f3aa9d98326"  # your driver store name
$DSPath = "C:\Windows\System32\DriverStore\FileRepository\$DSName"

# Create target directories
ssh -i $Key $Guest "mkdir -p /usr/lib/wsl/lib /usr/lib/wsl/drivers/$DSName"

# Copy stub libraries
Get-ChildItem "C:\Windows\System32\lxss\lib" -File | ForEach-Object {
    scp -i $Key $_.FullName "${Guest}:/usr/lib/wsl/lib/"
}

# Copy WSL core libs (libdxcore.so, libd3d12.so, libd3d12core.so)
Get-ChildItem "C:\Program Files\WSL\lib" -File | ForEach-Object {
    scp -i $Key $_.FullName "${Guest}:/usr/lib/wsl/lib/"
}

# Copy driver store files (skip gsp_*.bin firmware, not needed for CUDA)
Get-ChildItem $DSPath -File | Where-Object {
    ($_.Extension -match '^\.(so|bin)' -or $_.Name -match '\.(so|bin)(\.\d+)*$') -and
    $_.Name -notmatch '^gsp_'
} | ForEach-Object {
    scp -i $Key $_.FullName "${Guest}:/usr/lib/wsl/drivers/${DSName}/"
}
```
Then on the guest, create required symlinks:
```bash
cd /usr/lib/wsl/lib
ln -sf libcuda.so.1.1 libcuda.so.1
ln -sf libcuda.so.1 libcuda.so
ln -sf libd3d12core.so libD3D12Core.so
chmod -R a+rX /usr/lib/wsl
```
#### Verify
```bash
export LD_LIBRARY_PATH=/usr/lib/wsl/lib
python3 -c "import ctypes; c=ctypes.CDLL('libcuda.so'); print('cuInit:', c.cuInit(0))"
# Expected: cuInit: 0
```
### Changes

- **`pkgs/os-specific/linux/dxgkrnl/default.nix`** — new kernel module package. Fetches source from Microsoft's WSL2-Linux-Kernel repo via `fetchFromGitHub` with sparse checkout (~10 MB vs ~1 GB full clone), applies 5 compatibility patches.
- **`pkgs/top-level/linux-kernels.nix`** — register `dxgkrnl` in kernel packages.
- **`nixos/modules/virtualisation/hyperv-guest-gpu.nix`** — new NixOS module under `virtualisation.hypervGuest.dxgkrnl`. Loads dxgkrnl at boot, sets `/dev/dxg` to `root:video 0660` via udev.
- **`nixos/modules/module-list.nix`** — register the new module.
- **`nixos/doc/manual/release-notes/rl-2511.section.md`** — add release note entry.

### Testing

Tested on a Hyper-V Gen2 VM:
- Host: Windows 11 Pro for Workstations (build 26200), NVIDIA RTX 3090 (driver 590.52)
- Guest: NixOS 25.11, kernel 6.12.76
- `nixos-rebuild switch` succeeds, dxgkrnl auto-loads at boot
- `/dev/dxg` created with `root:video 0660` permissions
- CUDA `cuInit()` returns 0 with userspace drivers present
- PyTorch tensor arithmetic on `cuda:0` works
- Package also builds against kernel 6.18.17

Automated NixOS tests are not feasible for this module since GPU-PV requires a Hyper-V host with a physical GPU.

cc @peterhoeg (hyperv-guest maintainer) @patryk27 (kvmgt module maintainer)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/502687
base-commit: 26c3f082af6694613e68f030e792280e9536de35
