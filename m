From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.oci-containers.*: use docker 29
Date: Tue, 02 Jun 2026 20:32:28 +0000
Message-ID: <527284.patch.700d889afa20@nixpkgs.nixlore.dev>
In-Reply-To: <527284@nixpkgs.nixlore.dev>
References: <527284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527284/commits/700d889afa20c495f1550011229a2c19cee6ec68
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes eval with insecure packages disabled
---
 nixos/tests/oci-containers.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/oci-containers.nix b/nixos/tests/oci-containers.nix
index 9d41e4baffdf..5cf64adc2906 100644
--- a/nixos/tests/oci-containers.nix
+++ b/nixos/tests/oci-containers.nix
@@ -40,6 +40,8 @@ let
               };
             };
 
+            virtualisation.docker.package = lib.mkIf (backend == "docker") pkgs.docker_29;
+
             # Stop systemd from killing remaining processes if ExecStop script
             # doesn't work, so that proper stopping can be tested.
             systemd.services.${serviceName}.serviceConfig.KillSignal = "SIGCONT";
