From: "darkone-linux" <darkone-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] geneweb: init 7.1.0-beta2
Date: Fri, 22 May 2026 15:45:37 +0000
Message-ID: <522751.c4520173614@nixpkgs.nixlore.dev>
In-Reply-To: <522751@nixpkgs.nixlore.dev>
References: <522751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522751#issuecomment-4520173614
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To try directly in nixpkgs :
```sh
mkdir -p .geneweb-vm
cat > .geneweb-vm/vm.nix <<'NIXEOF'
(import <nixpkgs/nixos> {
  system = builtins.currentSystem;
  configuration = { config, lib, pkgs, ... }: {
    networking.hostName = "geneweb-test";
    services.geneweb = {
      enable = true;
      openFirewall = true;
      wizardPasswordFile = "/etc/geneweb/wizard-password";
      friendPassword = "friend-secret";
      databases.testbase = { };
    };
    environment.etc."geneweb/wizard-password".text = "wizard-secret";
    users.users.root.initialPassword = "geneweb";
    services.openssh.enable = true;
    services.openssh.settings.PermitRootLogin = "yes";
    environment.systemPackages = [ pkgs.curl ];
    virtualisation.vmVariant.virtualisation = {
      memorySize = 2048;
      cores = 2;
      graphics = false;
      forwardPorts = [
        { from = "host"; host.port = 2317; guest.port = config.services.geneweb.port; }
        { from = "host"; host.port = 2222; guest.port = 22; }
      ];
    };
    system.stateVersion = "25.11";
  };
}).vm
NIXEOF
nix-build -I nixpkgs=. .geneweb-vm/vm.nix -o .geneweb-vm/result
cd .geneweb-vm
exec result/bin/run-*-vm
rm -rf .geneweb-vm
```
- Service root : http://localhost:2317
- Wizard mode activation (writer) : http://localhost:2317/testbase?w=w wizard-secret / wizard-secret
- Root access available (geneweb)

Geneweb is a powerful genealogy software program that is robust and efficient. Its UI is currently being updated.
