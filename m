From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Mon, 14 Sep 2026 17:31:05 +0000
Message-ID: <552774.c5668027063@nixpkgs.nixlore.dev>
In-Reply-To: <552774@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#issuecomment-5668027063
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change breaks NixOS VMs on Linux too, at least for me:

Reproducer:
```nix
let
  pkgs =
    import
      # last commit in this PR
      (fetchTarball "https://github.com/nixos/nixpkgs/archive/de829fca8c2ee9b47e20f4e1459853a53a281c8b.tar.gz")
      {
        config = { };
        overlays = [ ];
      };
  nixos = pkgs.nixos (
    { modulesPath, ... }:
    {
      imports = [ (modulesPath + "/virtualisation/qemu-vm.nix") ];
      system.stateVersion = "26.05";
      virtualisation = {
        graphics = false;
        memorySize = 2048;
        diskSize = 4096;
      };
      services.getty.autologinUser = "root";
      users.users.root.password = "root";
    }
  );
in
nixos.config.system.build.vm
```
Console output
```log
qemu-system-x86_64: Failed to read msg header. Read -1 instead of 12. Original request 0.
qemu-system-x86_64: vhost_set_vring_kick failed: Input/output error (5)
qemu-system-x86_64: Error starting vhost: 5
qemu-system-x86_64: Failed to write msg. Wrote -1 instead of 20.
qemu-system-x86_64: vhost_set_vring_call failed 22
qemu-system-x86_64: Failed to set msg fds.
qemu-system-x86_64: vhost_set_vring_call failed 22
[2026-09-14T16:58:18Z ERROR virtiofsd] Waiting for daemon failed: HandleRequest(InvalidParam)
qemu-system-x86_64: Unexpected end-of-file before all data were read
qemu-system-x86_64: Failed to read msg header. Read -1 instead of 12. Original request 0.
qemu-system-x86_64: vhost_set_vring_kick failed: Input/output error (5)
qemu-system-x86_64: Error starting vhost: 5
qemu-system-x86_64: Failed to write msg. Wrote -1 instead of 20.
qemu-system-x86_64: vhost_set_vring_call failed 22
qemu-system-x86_64: Failed to set msg fds.
qemu-system-x86_64: vhost_set_vring_call failed 22
qemu-system-x86_64: Unexpected end-of-file before all data were read
qemu-system-x86_64: Failed to read msg header. Read -1 instead of 12. Original request 0.
qemu-system-x86_64: vhost_set_vring_kick failed: Input/output error (5)
qemu-system-x86_64: Error starting vhost: 5
qemu-system-x86_64: Failed to write msg. Wrote -1 instead of 20.
qemu-system-x86_64: vhost_set_vring_call failed 22
qemu-system-x86_64: Failed to set msg fds.
qemu-system-x86_64: vhost_set_vring_call failed 22
qemu-system-x86_64: Unexpected end-of-file before all data were read
...
[  OK  ] Reached target Initrd Root File System.
         Starting Mountpoints Configured in the Real Root...
[  OK  ] Finished Mountpoints Configured in the Real Root.
         Mounting /sysroot/nix/.ro-store...
         Mounting /sysroot/nix/.rw-store...
         Mounting /sysroot/run...
         Mounting /sysroot/tmp/shared...
         Mounting /sysroot/tmp/xchg...
[  OK  ] Mounted /sysroot/nix/.ro-store.
[  OK  ] Mounted /sysroot/nix/.rw-store.
[  OK  ] Mounted /sysroot/run.
[  OK  ] Mounted /sysroot/tmp/shared.
[  OK  ] Mounted /sysroot/tmp/xchg.
         Starting rw-sysroot-nix-store.service...
[  OK  ] Finished rw-sysroot-nix-store.service.
         Mounting /sysroot/nix/store...
[***   ] A start job is running for /sysroot/nix/store (1min 30s / 1min 30s)
[FAILED] Failed to mount /sysroot/nix/store.
See 'systemctl status sysroot-nix-store.mount' for details.
[DEPEND] Dependency failed for Initrd File Systems.
[DEPEND] Dependency failed for Find NixOS closure.
[  OK  ] Stopped Dispatch Password Requests to Console Directory Watch.
[  OK  ] Stopped target Basic System.
[  OK  ] Stopped target System Initialization.
[  OK  ] Started Emergency Shell.
[  OK  ] Reached target Emergency Mode.
         Starting Create Volatile Files and Directories in the Real Root...
[  OK  ] Finished Create Volatile Files and Directories in the Real Root.
You are in emergency mode. After logging in, type "journalctl -xb" to view
system logs, "systemctl reboot" to reboot, or "exit"
to continue bootup.

Cannot open access to console, the root account is locked.
See sulogin(8) man page for more details.

Press Enter to continue.

```
