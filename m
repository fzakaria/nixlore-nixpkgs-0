From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Sat, 17 Oct 2026 19:35:21 +0000
Message-ID: <547296.c6239686559@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#issuecomment-6239686559
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python package can take this simplification.
(Also, passing pname and version to fetchCargoVendor is recommended)
```patch
diff --git a/pkgs/development/python-modules/libloot/default.nix b/pkgs/development/python-modules/libloot/default.nix
index 481e9d6f00ae..4bcf43999f2b 100644
--- a/pkgs/development/python-modules/libloot/default.nix
+++ b/pkgs/development/python-modules/libloot/default.nix
@@ -18,8 +18,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-Pz13z0uQfTeo47NJORfZ8n8ucqZdoLVGNIsrf2+OOGA=";
   };

-  sourceRoot = "${finalAttrs.src.name}/python";
-  cargoRoot = "..";
+  buildAndTestSubdir = "python";

   nativeBuildInputs = [
     git
@@ -30,14 +29,10 @@ buildPythonPackage (finalAttrs: {
   ]);

   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) src;
+    inherit (finalAttrs) pname version src;
     hash = "sha256-IQowGdrol/JFoh+hGfhwoJ2FumkvbuZsp8Xx/V2hFdw=";
   };

-  env = {
-    CARGO_TARGET_DIR = "./target";
-  };
-
   # no tests
   doCheck = false;
```
