From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hplipWithPlugin: remove assert
Date: Mon, 21 Jul 2025 16:08:59 +0000
Message-ID: <427183.patch.715d372a0c89@nixpkgs.nixlore.dev>
In-Reply-To: <427183@nixpkgs.nixlore.dev>
References: <427183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427183/commits/715d372a0c894b4bd2dbb8a45c5ed0eb4590a028
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This assert is already handled by `meta.platforms`, which can be better
caught by CI than an `assert`. Also set `meta.platforms` to the earlier
defined `hplipPlatforms` for a single source of truth.
---
 pkgs/by-name/hp/hplip/package.nix | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index 286ba7d49f04..65133270291f 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -72,12 +72,6 @@ let
 
 in
 
-assert
-  withPlugin
-  ->
-    builtins.elem hplipArch pluginArches
-    || throw "HPLIP plugin not supported on ${stdenv.hostPlatform.system}";
-
 python3Packages.buildPythonApplication {
   inherit pname version;
   format = "other";
@@ -362,13 +356,7 @@ python3Packages.buildPythonApplication {
           bsd2
           gpl2Plus
         ];
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-      "armv6l-linux"
-      "armv7l-linux"
-      "aarch64-linux"
-    ];
+    platforms = lib.attrNames hplipPlatforms;
     maintainers = with lib.maintainers; [ ttuegel ];
   };
 }
