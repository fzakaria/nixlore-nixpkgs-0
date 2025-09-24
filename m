From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ncps: add support to the --netrc-file flag
Date: Wed, 24 Sep 2025 20:21:20 +0000
Message-ID: <445875.patch.09f91985f60e@nixpkgs.nixlore.dev>
In-Reply-To: <445875@nixpkgs.nixlore.dev>
References: <445875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445875/commits/09f91985f60e9868aabb3e5950767e673910677e
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ncps.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
index 9a518ca07b61..b0e821fee5b1 100644
--- a/nixos/modules/services/networking/ncps.nix
+++ b/nixos/modules/services/networking/ncps.nix
@@ -50,6 +50,7 @@ let
     ++ (lib.optional (cfg.cache.secretKeyPath != null) "--cache-secret-key-path='%d/secretKey'")
     ++ (lib.forEach cfg.upstream.caches (url: "--upstream-cache='${url}'"))
     ++ (lib.forEach cfg.upstream.publicKeys (pk: "--upstream-public-key='${pk}'"))
+    ++ (lib.optional (cfg.netrcFile != null) "--netrc-file='${cfg.netrcFile}'")
   );
 
   isSqlite = lib.strings.hasPrefix "sqlite:" cfg.cache.databaseURL;
@@ -211,6 +212,16 @@ in
           '';
         };
       };
+
+      netrcFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "/etc/nix/netrc";
+        description = ''
+          The path to netrc file for upstream authentication.
+          When unspecified ncps will look for ``$HOME/.netrc`.
+        '';
+      };
     };
   };
 
