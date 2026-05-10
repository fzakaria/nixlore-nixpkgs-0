From: "SPFabGerman" <SPFabGerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nvidia: Runtime D3 power management not working
Date: Sun, 10 May 2026 17:07:46 +0000
Message-ID: <518773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518773
X-GitHub-Login: SPFabGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I have a laptop with a dedicated NVIDIA GPU (GeForce RTX 3050 Ti), that I use via PRIME offloading. I noticed that my dGPU never seems to be turned off (suspended / entering `D3cold` power state) when not in use, but instead always remains on and consumes power.
After debugging the issue somewhat, I suspect the underlying reason is that the necessary udev rules for the power management are not applied correctly, leaving the `power/control` attribute of the device on `on` instead of `auto` (see below). Manually setting the attribute afterwards somewhat fixes the issue.

### Steps to reproduce

1. Setup NVIDIA PRIME with Power Management:
```
{
  hardware.nvidia.open = true;
  hardware.nvidia.prime = {
    offload.enable = true;
    offload.enableOffloadCmd = true;
    intelBusId = "PCI:0@0:2:0";
    nvidiaBusId = "PCI:1@0:0:0";
  };
  hardware.nvidia.powerManagement = {
    enable = true;
    finegrained = true;
  };
}
```
2. Rebuild NixOS and reboot
3. Check that D3 Power Management is available:
```
$ cat /proc/driver/nvidia/gpus/0000:01:00.0/power
Runtime D3 status:          Enabled (fine-grained)
...
```
4. Check for correct modprobe rules and correct UDev rules (see https://download.nvidia.com/XFree86/Linux-x86_64/550.107.02/README/dynamicpowermanagement.html):
```
$ cat /etc/modprobe.d/nixos.conf
...
options nvidia NVreg_DynamicPowerManagement=0x02 NVreg_PreserveVideoMemoryAllocations=1 NVreg_UseKernelSuspendNotifiers=1
...
```
```
$ cat /etc/udev/rules.d/99-local.rules
...
# Enable runtime PM for NVIDIA VGA/3D controller devices on driver bind
ACTION=="bind", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x030000", TEST=="power/control", ATTR{power/control}="auto"
ACTION=="bind", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x030200", TEST=="power/control", ATTR{power/control}="auto"

# Disable runtime PM for NVIDIA VGA/3D controller devices on driver unbind
ACTION=="unbind", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x030000", TEST=="power/control", ATTR{power/control}="on"
ACTION=="unbind", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x030200", TEST=="power/control", ATTR{power/control}="on"
...
```
5. Ensure no process uses the NVIDIA GPU with `nvidia-smi`.
6. Check GPU power state (see also https://wiki.archlinux.org/title/PRIME#PCI-Express_Runtime_D3_(RTD3)_Power_Management) and device attribute `power/control`:
```
$ cat /sys/bus/pci/devices/0000:01:00.0/power/runtime_status
active
$ cat /sys/class/drm/card0/device/power_state
D0
$ cat /sys/bus/pci/devices/0000:01:00.0/power/control
on
```

### Expected behaviour

I expect that the udev rules for driver-bind be applied correctly:
```
$ cat /sys/bus/pci/devices/0000:01:00.0/power/control
auto
```

With Runtime D3 power management working, the dGPU should be powered off after a few seconds without use:
```
$ cat /sys/class/drm/card0/device/power_state
D3cold
$ cat /sys/bus/pci/devices/0000:01:00.0/power/runtime_status
suspended
```

Manually setting the attribute after boot via `echo auto | sudo tee /sys/bus/pci/devices/0000:01:00.0/power/control` somewhat fixes the issue, as that the dGPU succesfully enters the `D3hot` power state after a few seconds without use. This is an improvement, but still not optimal, as the dGPU still draws some power. It is also not a persistent solution.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

- The issue is present with both the open and closed source drivers.
- To confirm that this is really a NixOS bug, I also tested this with a default ArchLinux installation (which I had in dual boot) on the same hardware, where this bug didn't occur. (The dGPU also enters the `D3cold` power state without issues.)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`

### Notify maintainers

@Kiskae @edwtjo 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518773
