From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: containers of NixOS tests cannot ssh into another container
Date: Thu, 08 Oct 2026 10:03:52 +0000
Message-ID: <571668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571668
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error:

```
Bad owner or permissions on /nix/store/l5hiab3932k2n4d6nirh09mk6xgxp61w-systemd-261.3/lib/systemd/ssh_config.d/20-systemd-ssh-proxy.conf
```

reproducer:

```nix
# flake.nix
{
  # nixos-unstable 2026-10-08
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/151fa4e8ddfdd8dd25d945ad94ed54a13de9f6e4";
  outputs =
    { nixpkgs, self }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      mkTest = systemd-ssh-proxy: pkgs.testers.runNixOSTest {
        name = "my-test";
        containers.local = { config, ... }: {
          programs.ssh.systemd-ssh-proxy.enable = systemd-ssh-proxy;
          environment.etc.ssh-private-key = {
            text = ''
              -----BEGIN OPENSSH PRIVATE KEY-----
              b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW
              QyNTUxOQAAACCQVnMW/wZWqrdWrjrRPhfEFFq1KLYguagSflLhFnVQmwAAAJASuMMnErjD
              JwAAAAtzc2gtZWQyNTUxOQAAACCQVnMW/wZWqrdWrjrRPhfEFFq1KLYguagSflLhFnVQmw
              AAAEDIN2VWFyggtoSPXcAFy8dtG1uAig8sCuyE21eMDt2GgJBWcxb/Blaqt1auOtE+F8QU
              WrUotiC5qBJ+UuEWdVCbAAAACnJvb3RAbml4b3MBAgM=
              -----END OPENSSH PRIVATE KEY-----
            '';
            mode = "0600";
          };
          programs.ssh.extraConfig = ''
            StrictHostKeyChecking=no
            IdentityFile=/etc/${config.environment.etc.ssh-private-key.target}
          '';
          systemd.targets.network-online.wantedBy = [ "multi-user.target" ];
          systemd.services.wait-ssh-to-remote = {
            description = "Wait for SSH to Remote";
            documentation = [
              "https://systemd.io/NETWORK_ONLINE/#modifying-the-meaning-of-network-onlinetarget"
              "man:systemd.special(7)"
            ];
            after = [ "nss-lookup.target" ];
            before = [ "network-online.target" ];
            wantedBy = [ "network-online.target" ];
            serviceConfig = {
              Type = "oneshot";
              RemainAfterExit = true;
            };
            path = [ config.programs.ssh.package ];
            script = ''
              until ssh -o ConnectTimeout=1 remote true
              do
                sleep 1
              done
            '';
          };
        };
        containers.remote = {
          services.openssh.enable = true;
          users.users.root.openssh.authorizedKeys.keys = [
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJBWcxb/Blaqt1auOtE+F8QUWrUotiC5qBJ+UuEWdVCb root@nixos"
          ];
        };
        testScript = ''
          start_all()
          for machine in (local, remote):
            machine.wait_for_unit("default.target")
        '';
      };
    in
    {
      packages.${system} = {
        default = self.packages.${system}.timeout;
        pass = mkTest false;
        timeout = mkTest true;
      };
    };
}
```

cc @kmein @jfly @NixOS/test-driver

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571668
