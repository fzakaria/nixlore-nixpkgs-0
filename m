From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.tls:_2.1.0_=E2=86=92_2.1.2?=
Date: Mon, 10 Aug 2026 07:41:20 +0000
Message-ID: <551034.patch.36ba106ed356@nixpkgs.nixlore.dev>
In-Reply-To: <551034@nixpkgs.nixlore.dev>
References: <551034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551034/commits/36ba106ed356837f964311831fb6098bb0eb0b4c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tls/default.nix   | 12 ++++++++----
 pkgs/development/ocaml-modules/tls/lwt.nix       |  2 --
 pkgs/development/ocaml-modules/tls/miou-unix.nix |  4 ++--
 3 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tls/default.nix b/pkgs/development/ocaml-modules/tls/default.nix
index de4b3615fecf..514a7d8bb273 100644
--- a/pkgs/development/ocaml-modules/tls/default.nix
+++ b/pkgs/development/ocaml-modules/tls/default.nix
@@ -2,6 +2,7 @@
   lib,
   fetchurl,
   buildDunePackage,
+  digestif,
   domain-name,
   fmt,
   logs,
@@ -10,6 +11,7 @@
   mirage-crypto-ec,
   mirage-crypto-pk,
   mirage-crypto-rng,
+  ohex,
   ptime,
   x509,
   ipaddr,
@@ -19,25 +21,27 @@
 
 buildDunePackage (finalAttrs: {
   pname = "tls";
-  version = "2.1.0";
+  version = "2.1.2";
 
   src = fetchurl {
     url = "https://github.com/mirleft/ocaml-tls/releases/download/v${finalAttrs.version}/tls-${finalAttrs.version}.tbz";
-    hash = "sha256-2nmWB4n6QYtiv4nNUk6ZgVxQEEE7wYnw8zlmuNC4htI=";
+    hash = "sha256-1RlAWHvOlHXJd8WWkEyBedzXhNnvbdmv4+Y0zKlAyfM=";
   };
 
   propagatedBuildInputs = [
+    digestif
     domain-name
     fmt
-    logs
+    ipaddr
     kdf
+    logs
     mirage-crypto
     mirage-crypto-ec
     mirage-crypto-pk
     mirage-crypto-rng
+    ohex
     ptime
     x509
-    ipaddr
   ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/tls/lwt.nix b/pkgs/development/ocaml-modules/tls/lwt.nix
index 76bc7973b16b..bea6a16e50c0 100644
--- a/pkgs/development/ocaml-modules/tls/lwt.nix
+++ b/pkgs/development/ocaml-modules/tls/lwt.nix
@@ -10,8 +10,6 @@ buildDunePackage {
 
   inherit (tls) src meta version;
 
-  minimalOCamlVersion = "4.11";
-
   doCheck = true;
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/tls/miou-unix.nix b/pkgs/development/ocaml-modules/tls/miou-unix.nix
index ddf031bd57e6..ab3523af6ec3 100644
--- a/pkgs/development/ocaml-modules/tls/miou-unix.nix
+++ b/pkgs/development/ocaml-modules/tls/miou-unix.nix
@@ -3,7 +3,7 @@
   crowbar,
   hxd,
   miou,
-  mirage-crypto-rng-miou-unix,
+  mirage-crypto-rng,
   ohex,
   ptime,
   rresult,
@@ -25,7 +25,7 @@ buildDunePackage {
   checkInputs = [
     crowbar
     hxd
-    mirage-crypto-rng-miou-unix
+    mirage-crypto-rng
     ohex
     ptime
     rresult
