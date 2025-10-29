From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/services.openvpn: add package option"
Date: Wed, 29 Oct 2025 14:16:37 +0000
Message-ID: <456733.patch.682619fbe753@nixpkgs.nixlore.dev>
In-Reply-To: <456733@nixpkgs.nixlore.dev>
References: <456733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456733/commits/682619fbe753f6da36e1fe7cab328896dc26cec5
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/openvpn.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
index c9dd6230c2e2..92eb774eab01 100644
--- a/nixos/modules/services/networking/openvpn.nix
+++ b/nixos/modules/services/networking/openvpn.nix
@@ -11,6 +11,8 @@ let
 
   cfg = config.services.openvpn;
 
+  inherit (pkgs) openvpn;
+
   makeOpenVPNJob =
     cfg: name:
     let
@@ -75,7 +77,7 @@ let
         pkgs.net-tools
       ];
 
-      serviceConfig.ExecStart = "@${cfg.package}/sbin/openvpn openvpn --suppress-timestamps --config ${configFile}";
+      serviceConfig.ExecStart = "@${openvpn}/sbin/openvpn openvpn --suppress-timestamps --config ${configFile}";
       serviceConfig.Restart = "always";
       serviceConfig.Type = "notify";
     };
@@ -164,8 +166,6 @@ in
               '';
             };
 
-            package = lib.mkPackageOption pkgs "openvpn" { };
-
             up = mkOption {
               default = "";
               type = types.lines;
