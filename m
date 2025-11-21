From: "AlexeyMatskevich" <AlexeyMatskevich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-container-toolkit: Boot deadlock with udev and wait-for-nvidia-devices in 1.18.0
Date: Fri, 21 Nov 2025 05:37:42 +0000
Message-ID: <463645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463645
X-GitHub-Login: AlexeyMatskevich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11.20251120.33dee00)

### Describe the bug

After upgrading to nvidia-container-toolkit 1.18.0 (from 1.17.9), the system experiences a **boot deadlock** that prevents successful startup. The issue is caused by a circular dependency between:

1. **udev worker** attempting to restart `nvidia-container-toolkit-cdi-generator.service` (blocking operation)
2. **nvidia-container-toolkit-cdi-generator.service** waiting for `/dev/nvidia*` devices via `wait-for-nvidia-devices` script
3. **udev** being blocked and unable to create the devices

This results in a 3-minute timeout during boot, repeated service restart failures, and eventual system hang.

### Steps to reproduce

1. Enable nvidia-container-toolkit:
```nix
hardware.nvidia-container-toolkit.enable = true;
```
2. Configure a docker container using CDI GPU devices:
```nix
virtualisation.oci-containers.containers."example" = {
  image = "nvidia/cuda:12.0-base";
  extraOptions = [ "--device=nvidia.com/gpu=all" ];
};
```
3. Upgrade system to nixpkgs unstable with nvidia-container-toolkit 1.18.0

4. Reboot

### Expected behaviour

System should boot normally within reasonable time (< 30 seconds for nvidia services), nvidia devices should be available, and docker containers with GPU access should start successfully.

### Relevant log output

**Boot logs showing the deadlock (anonymized):**
```
[timestamp] kernel: nvidia-modeset: Loading NVIDIA UNIX Open Kernel Mode Setting Driver for x86_64  580.105.08
[timestamp] systemd-modules-load[2062]: Inserted module 'nvidia_uvm'
[timestamp] kernel: [drm] Initialized nvidia-drm 0.0.0 for 0000:2d:00.0 on minor 1

# udev worker attempts to restart CDI generator and blocks
[timestamp+62s] (udev-worker)[2106]: nvidia: Spawned process '/nix/store/...-systemd-258.1/bin/systemctl restart nvidia-container-toolkit-cdi-generator.service' [2254] is taking longer than 59s to complete.
[timestamp+62s] (udev-worker)[2171]: nvidia: Spawned process '/nix/store/...-systemd-258.1/bin/systemctl restart nvidia-container-toolkit-cdi-generator.service' [2253] is taking longer than 59s to complete.
[timestamp+62s] systemd-udevd[2077]: nvidia: Worker [2106] processing SEQNUM=3945 is taking a long time.

# CDI generator starts but waits for devices that will never appear
[timestamp+68s] systemd[1]: Starting Container Device Interface (CDI) for Nvidia generator...
[timestamp+68s] wait-for-nvidia-devices[3481]: wait-for-nvidia-devices: expecting 1 /dev/nvidiaN device node(s).

# Timeout after 60 seconds
[timestamp+128s] wait-for-nvidia-devices[3481]: wait-for-nvidia-devices: timed out after 60 seconds; expected 1 node(s) but found 0.
[timestamp+128s] systemd[1]: nvidia-container-toolkit-cdi-generator.service: Control process exited, code=exited, status=1/FAILURE
[timestamp+128s] systemd[1]: nvidia-container-toolkit-cdi-generator.service: Failed with result 'exit-code'.

# udev finally kills the blocked workers after 3 minutes
[timestamp+189s] (udev-worker)[2106]: nvidia: Spawned process '/nix/store/...-systemd-258.1/bin/systemctl restart nvidia-container-toolkit-cdi-generator.service' [2254] timed out after 2min 59s, killing.
[timestamp+189s] (udev-worker)[2106]: nvidia: Process '/nix/store/...-systemd-258.1/bin/systemctl restart nvidia-container-toolkit-cdi-generator.service' terminated by signal KILL.

# This cycle repeats multiple times, eventually causing boot failure
```
### Root cause analysis

The issue was introduced in nvidia-container-toolkit 1.18.0 with the addition of:

1. **ExecStartPre** script `wait-for-nvidia-devices` that blocks until `/dev/nvidia*` devices exist
2. **udev rule** that triggers synchronous restart of the CDI generator when nvidia kernel module loads
```bash
# /etc/udev/rules.d/99-local.rules (auto-generated)
KERNEL=="nvidia", RUN+="/nix/store/.../systemctl restart nvidia-container-toolkit-cdi-generator.service"
```
The udev `RUN+=` is **blocking by default**, causing the deadlock.

### Workaround

The following NixOS module resolves the issue:
```nix
{ config, lib, pkgs, ... }:

{
  # Override nvidia-container-toolkit-cdi-generator service
  # to fix deadlock issue with wait-for-nvidia-devices
  systemd.services.nvidia-container-toolkit-cdi-generator = {
    # Remove ExecStartPre that waits for devices (causes deadlock with udev)
    serviceConfig = {
      ExecStartPre = lib.mkForce [];
    };
    # Ensure service runs after modules are loaded
    after = [ "systemd-modules-load.service" ];
    wants = [ "systemd-modules-load.service" ];
  };
}
```
**Why this works:**
- Removes the `wait-for-nvidia-devices` blocking script
- Allows CDI generator to run immediately after nvidia modules load
- Breaks the circular dependency

**Boot logs after applying workaround:**
```
[timestamp] systemd-modules-load[2062]: Inserted module 'nvidia_uvm'
[timestamp+9s] systemd[1]: Starting Container Device Interface (CDI) for Nvidia generator...
[timestamp+9s] nvidia-cdi-generator: time="..." level=info msg="Generated CDI spec with version 1.0.0"
[timestamp+9s] systemd[1]: Finished Container Device Interface (CDI) for Nvidia generator.
[timestamp+15s] docker-container-start: Application startup complete.
```
Boot time improved from 3+ minutes (with failures) to ~15 seconds (successful).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.11 (Xantusia), 25.11.20251120.33dee00`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nvidia driver: `580.105.08 (open kernel module)`
 - graphics card: `NVIDIA GeForce RTX 4000 series`

### Additional context

- Issue occurs on systems using `hardware.nvidia-container-toolkit.enable = true` with docker/podman containers requiring GPU access
- Previous version (1.17.9) did not have `wait-for-nvidia-devices` and worked correctly
- The `systemd-udev-settle.service` also fails due to the blocked udev workers

### Suggested fix

1. Make the udev rule non-blocking: `RUN+="/path/to/systemctl --no-block restart ..."`
2. Or remove `wait-for-nvidia-devices` entirely and rely on systemd service ordering
3. Or make the wait script non-blocking with a background job

### Notify maintainers

@christoph-heiss @cpcloud (nvidia-container-toolkit maintainers)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463645
