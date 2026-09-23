From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.happy-eyeballs:_2.0.1_=E2=86=92_2.0.2?=
Date: Wed, 23 Sep 2026 13:43:48 +0000
Message-ID: <566205.patch.92746c30c981@nixpkgs.nixlore.dev>
In-Reply-To: <566205@nixpkgs.nixlore.dev>
References: <566205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566205/commits/92746c30c981dc07e68c4016bef0c311a029e51c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/happy-eyeballs/default.nix      |  6 ++----
 .../ocaml-modules/happy-eyeballs/lwt.nix          |  6 ++----
 .../ocaml-modules/happy-eyeballs/miou-unix.nix    |  6 +++---
 .../ocaml-modules/happy-eyeballs/mirage.nix       | 15 +++++----------
 4 files changed, 12 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/default.nix b/pkgs/development/ocaml-modules/happy-eyeballs/default.nix
index e0686ed37fe3..01f3aeeb486b 100644
--- a/pkgs/development/ocaml-modules/happy-eyeballs/default.nix
+++ b/pkgs/development/ocaml-modules/happy-eyeballs/default.nix
@@ -11,13 +11,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "happy-eyeballs";
-  version = "2.0.1";
-
-  minimalOCamlVersion = "4.08";
+  version = "2.0.2";
 
   src = fetchurl {
     url = "https://github.com/roburio/happy-eyeballs/releases/download/v${finalAttrs.version}/happy-eyeballs-${finalAttrs.version}.tbz";
-    hash = "sha256-slVFiDApMbqF4Yhh5hCjraeCNJbU1JoZXpU1VsNR0mk=";
+    hash = "sha256-C9yLKA8FtciilZgjgvCX1MtxP/BV9pPP1/5kqN5t3Yw=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix b/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix
index e5b6cf3660e1..8821fe936d6b 100644
--- a/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix
+++ b/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix
@@ -17,19 +17,17 @@ buildDunePackage {
 
   inherit (happy-eyeballs) src version;
 
-  minimalOCamlVersion = "4.08";
-
   buildInputs = [
     cmdliner
     duration
     domain-name
     ipaddr
     fmt
-    mtime
+    dns
   ];
 
   propagatedBuildInputs = [
-    dns
+    mtime
     happy-eyeballs
     logs
     lwt
diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/miou-unix.nix b/pkgs/development/ocaml-modules/happy-eyeballs/miou-unix.nix
index de396a05174e..77cb99d34480 100644
--- a/pkgs/development/ocaml-modules/happy-eyeballs/miou-unix.nix
+++ b/pkgs/development/ocaml-modules/happy-eyeballs/miou-unix.nix
@@ -20,14 +20,14 @@ buildDunePackage {
     duration
     domain-name
     fmt
-    ipaddr
-    mtime
+    logs
   ];
 
   propagatedBuildInputs = [
     happy-eyeballs
-    logs
+    ipaddr
     miou
+    mtime
   ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix b/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix
index 49b6e7a86707..e8949ce77bdd 100644
--- a/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix
+++ b/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix
@@ -17,21 +17,16 @@ buildDunePackage {
 
   inherit (happy-eyeballs) src version;
 
-  minimalOCamlVersion = "4.08";
-
-  buildInputs = [
-    duration
-    ipaddr
+  propagatedBuildInputs = [
     domain-name
+    duration
     fmt
-    mirage-mtime
-    mirage-sleep
-  ];
-
-  propagatedBuildInputs = [
     happy-eyeballs
+    ipaddr
     logs
     lwt
+    mirage-mtime
+    mirage-sleep
     tcpip
   ];
 
