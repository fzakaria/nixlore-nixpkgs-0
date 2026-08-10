From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.mirage-crypto:_2.1.0_=E2=86=92_2.3.0?=
Date: Mon, 10 Aug 2026 20:52:24 +0000
Message-ID: <551266.patch.92ae09009b6f@nixpkgs.nixlore.dev>
In-Reply-To: <551266@nixpkgs.nixlore.dev>
References: <551266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551266/commits/92ae09009b6f0fa61bcb08183899a53a8fb5f4f6
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mirage-crypto/default.nix   |  4 +-
 .../mirage-crypto/rng-miou-unix.nix           | 39 -------------------
 pkgs/top-level/ocaml-packages.nix             |  4 --
 3 files changed, 2 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/mirage-crypto/rng-miou-unix.nix

diff --git a/pkgs/development/ocaml-modules/mirage-crypto/default.nix b/pkgs/development/ocaml-modules/mirage-crypto/default.nix
index 88288e3d2510..02772c62c66c 100644
--- a/pkgs/development/ocaml-modules/mirage-crypto/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-crypto/default.nix
@@ -12,11 +12,11 @@ buildDunePackage (finalAttrs: {
   minimalOCamlVersion = "4.13";
 
   pname = "mirage-crypto";
-  version = "2.1.0";
+  version = "2.3.0";
 
   src = fetchurl {
     url = "https://github.com/mirage/mirage-crypto/releases/download/v${finalAttrs.version}/mirage-crypto-${finalAttrs.version}.tbz";
-    hash = "sha256-++2omj17+pmS/b7z67/HKA/O/dQloEBeMzBRJc1AmBU=";
+    hash = "sha256-hA+/QTZgW0ofHdXAYRkyonT+O/l0ZMgqazqXMaaOII4=";
   };
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/mirage-crypto/rng-miou-unix.nix b/pkgs/development/ocaml-modules/mirage-crypto/rng-miou-unix.nix
deleted file mode 100644
index ec4d18a9597f..000000000000
--- a/pkgs/development/ocaml-modules/mirage-crypto/rng-miou-unix.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  buildDunePackage,
-  mirage-crypto-rng,
-  miou,
-  logs,
-  duration,
-  mtime,
-  digestif,
-  ohex,
-}:
-
-buildDunePackage {
-  pname = "mirage-crypto-rng-miou-unix";
-
-  inherit (mirage-crypto-rng) version src;
-
-  doCheck = true;
-  checkInputs = [
-
-  ];
-
-  propagatedBuildInputs = [
-    miou
-    logs
-    mirage-crypto-rng
-    duration
-    mtime
-    digestif
-    ohex
-  ];
-
-  meta = mirage-crypto-rng.meta // {
-    description = "Feed the entropy source in an miou.unix-friendly way";
-    longDescription = ''
-      Mirage-crypto-rng-miou-unix feeds the entropy source for Mirage_crypto_rng-based
-      random number generator implementations, in an miou.unix-friendly way.
-    '';
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 55158716f6ec..41be3ac97415 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1344,10 +1344,6 @@ let
           callPackage ../development/ocaml-modules/mirage-crypto/rng-mirage.nix
             { };
 
-        mirage-crypto-rng-miou-unix =
-          callPackage ../development/ocaml-modules/mirage-crypto/rng-miou-unix.nix
-            { };
-
         mirage-device = callPackage ../development/ocaml-modules/mirage-device { };
 
         mirage-flow = callPackage ../development/ocaml-modules/mirage-flow { };
