From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tests are flaky if virtualisation.interfaces.enp0s3 is set
Date: Fri, 06 Feb 2026 04:39:22 +0000
Message-ID: <487520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487520
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following flake contains two flaky tests (`oftenTimeout` and `oftenTimeoutSystemdInitrd`) and two non-flaky tests (`goodUseNetworkd` and `goodAnotherName`).  When run multiple times, the two flaky tests often timeout.

Comparing `oftenTimeout` and `goodAnotherName`, we find that `enp0s3` is flaky but `enp1s3` is not, which is quite unexpected and interesting.

```nix
# flake.nix
{
  description = "Minimal reproducible example of flaky virtualisation.interfaces.enp0s3";
  # 2026-02-05
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/00c21e4c93d963c50d4c0c89bfa84ed6e0694df2";
  outputs =
    { nixpkgs, self }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      mkTest =
        interface: useNetworkd: useSystemdInitrd:
        pkgs.testers.runNixOSTest {
          name = "ifname";
          nodes.machine = {
            networking.useNetworkd = useNetworkd;
            boot.initrd.systemd.enable = useSystemdInitrd;
            virtualisation.interfaces.${interface} = {
              vlan = 1;
              assignIP = true;
            };
          };
          testScript = ''machine.wait_for_unit("multi-user.target", timeout=60)'';
        };
    in
    {
      packages.${system} = {
        default = self.packages.${system}.oftenTimeout;
        oftenTimeout = mkTest "enp0s3" false false;
        oftenTimeoutSystemdInitrd = mkTest "enp0s3" false true;
        goodUseNetworkd = mkTest "enp0s3" true false;
        goodAnotherName = mkTest "enp1s3" false false;
      };
    };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487520
