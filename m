From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idrisPackages.descncrunch: drop
Date: Sat, 11 Oct 2025 14:21:48 +0000
Message-ID: <451012.patch.566b92321844@nixpkgs.nixlore.dev>
In-Reply-To: <451012@nixpkgs.nixlore.dev>
References: <451012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451012/commits/566b92321844604ae11e605bce7bf73355ba4706
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 pkgs/development/idris-modules/default.nix    |  3 +--
 .../development/idris-modules/descncrunch.nix | 27 -------------------
 2 files changed, 1 insertion(+), 29 deletions(-)
 delete mode 100644 pkgs/development/idris-modules/descncrunch.nix

diff --git a/pkgs/development/idris-modules/default.nix b/pkgs/development/idris-modules/default.nix
index 7272318511d9..9c7ba500961c 100644
--- a/pkgs/development/idris-modules/default.nix
+++ b/pkgs/development/idris-modules/default.nix
@@ -97,8 +97,6 @@ let
 
       derive = callPackage ./derive.nix { };
 
-      descncrunch = callPackage ./descncrunch.nix { };
-
       dict = callPackage ./dict.nix { };
 
       dom = callPackage ./dom.nix { };
@@ -227,6 +225,7 @@ let
     // builtins_
     // pkgs.lib.optionalAttrs config.allowAliases {
       # removed packages
+      descncrunch = throw "descncrunch has been removed because it has been marked as broken since 2018."; # Added 2025-10-11
       protobuf = throw "idrisPackages.protobuf has been removed: abandoned by upstream"; # Added 2022-02-06
       sdl = throw "'idrisPackages.sdl' has been removed, as it was broken and unmaintained"; # added 2024-05-09
     };
diff --git a/pkgs/development/idris-modules/descncrunch.nix b/pkgs/development/idris-modules/descncrunch.nix
deleted file mode 100644
index 6ec4c9a4d708..000000000000
--- a/pkgs/development/idris-modules/descncrunch.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  pruviloj,
-  lib,
-}:
-build-idris-package {
-  pname = "descncrunch";
-  version = "2017-11-15";
-
-  idrisDeps = [ pruviloj ];
-
-  src = fetchFromGitHub {
-    owner = "ahmadsalim";
-    repo = "desc-n-crunch";
-    rev = "261d9718504b8f0572c4fe7ae407a0231779bcab";
-    sha256 = "09fh334aga1z1hbw79507rdv7qsh0mqzb89lvpznn7vzi9zkl8fx";
-  };
-
-  meta = {
-    description = "Descriptions, levitation, and reflecting the elaborator";
-    homepage = "https://github.com/ahmadsalim/desc-n-crunch";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.brainrape ];
-    broken = true;
-  };
-}
