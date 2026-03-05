From: "ambiso" <ambiso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: fix virt-secret-init-encryption
Date: Thu, 05 Mar 2026 10:14:56 +0000
Message-ID: <496839.c4003952762@nixpkgs.nixlore.dev>
In-Reply-To: <496839@nixpkgs.nixlore.dev>
References: <496839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496839#issuecomment-4003952762
X-GitHub-Login: ambiso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing this with 

```nix
{
  inputs.nixpkgs.url = "github:ryand56/nixpkgs/fix/libvirt/vsie";

  outputs =
    { self, nixpkgs, ... }:
    {
      vm = self.nixosConfigurations.vm.config.system.build.vm;
      nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          {
            virtualisation.libvirtd.enable = true;
            users.users.root.password = "";
            system.stateVersion = "25.05";
          }
        ];
      };
    };
}
```

and then `nix build .#vm && ./result/bin/run-nixos-vm` I get:

```
[root@nixos:~]# systemctl status virt-secret-init-encryption.service --no-pager
× virt-secret-init-encryption.service
     Loaded: loaded (/etc/systemd/system/virt-secret-init-encryption.service; linked; preset: ignored)
     Active: failed (Result: exit-code) since Thu 2026-03-05 10:14:23 UTC; 2min 43s ago
 Invocation: 44e8cca779b440c19cca57233b204473
    Process: 633 ExecStart=/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash -c umask 0077 && (dd if=/dev/random status=none bs=32 count=1 | systemd-creds encrypt --name=secrets-encryption-key - /var/lib/libvirt/secrets/secrets-encryption-key) (code=exited, status=1/FAILURE)
   Main PID: 633 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 8K read, 0B written
   Mem peak: 2.5M
        CPU: 15ms

Mar 05 10:14:23 nixos systemd[1]: Starting virt-secret-init-encryption.service...
Mar 05 10:14:23 nixos bash[647]: /nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash: line 1: dd: command not found
Mar 05 10:14:23 nixos systemd-creds[648]: Credential secret file '/var/lib/systemd/credential.secret' is not located on encrypted media, using anyway.
Mar 05 10:14:23 nixos systemd-creds[648]: Failed to write result: No such file or directory
Mar 05 10:14:23 nixos systemd[1]: virt-secret-init-encryption.service: Main process exited, code=exited, status=1/FAILURE
Mar 05 10:14:23 nixos systemd[1]: virt-secret-init-encryption.service: Failed with result 'exit-code'.
Mar 05 10:14:23 nixos systemd[1]: Failed to start virt-secret-init-encryption.service.
```
