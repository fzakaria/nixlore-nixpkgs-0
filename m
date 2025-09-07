From: "ParsaNobahari" <parsa.nobahari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/v2raya: add extraArgs option
Date: Sun, 07 Sep 2025 14:09:15 +0000
Message-ID: <440949.patch.73b4f4f3457b@nixpkgs.nixlore.dev>
In-Reply-To: <440949@nixpkgs.nixlore.dev>
References: <440949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440949/commits/73b4f4f3457b3fa56b1abc8aa586ab3432cac052
X-GitHub-Login: ParsaNobahari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/v2raya.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
index acc0a38b049f..c7c89efb717f 100644
--- a/nixos/modules/services/networking/v2raya.nix
+++ b/nixos/modules/services/networking/v2raya.nix
@@ -21,6 +21,17 @@ in
         example = "pkgs.xray";
         extraDescription = "This is the package used for overriding the value of the `v2ray` attribute in the package set by `services.v2raya.package`.";
       };
+
+      extraArgs = mkOption {
+        description = "Extra command line arguments. see `v2raya --help` for more details.";
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+
+        example = [
+          "--log-disable-color"
+          "--version"
+        ];
+      };
     };
   };
 
@@ -50,7 +61,11 @@ in
 
         serviceConfig = {
           User = "root";
-          ExecStart = "${getExe (cfg.package.override { v2ray = cfg.cliPackage; })} --log-disable-timestamp";
+          ExecStart = toString [
+            (getExe (cfg.package.override { v2ray = cfg.cliPackage; }))
+            "--log-disable-timestamp"
+            cfg.extraArgs
+          ];
           Environment = [ "V2RAYA_LOG_FILE=/var/log/v2raya/v2raya.log" ];
           LimitNPROC = 500;
           LimitNOFILE = 1000000;
