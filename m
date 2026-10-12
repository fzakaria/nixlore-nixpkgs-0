From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.wasmcert: release 2.2.1
Date: Mon, 12 Oct 2026 20:48:50 +0000
Message-ID: <573363.patch.a787c5838383@nixpkgs.nixlore.dev>
In-Reply-To: <573363@nixpkgs.nixlore.dev>
References: <573363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573363/commits/a787c5838383e43958b5cb1660220c70f6c257d2
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/CertiRocq/default.nix | 6 ++++--
 pkgs/development/rocq-modules/wasmcert/default.nix  | 2 ++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 358b7ff3f29a..0863fd887e96 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -21,10 +21,11 @@ mkCoqDerivation {
   inherit version;
   defaultVersion =
     let
-      case = coq: mr: out: {
+      case = coq: mr: wc: out: {
         cases = [
           coq
           mr
+          wc
         ];
         inherit out;
       };
@@ -33,9 +34,10 @@ mkCoqDerivation {
       [
         coq.coq-version
         metarocq-erasure-plugin.version
+        wasmcert.version
       ]
       [
-        (case "9.1" "1.5.1-9.1" "0.9.1+9.1")
+        (case "9.1" "1.5.1-9.1" "2.2.0" "0.9.1+9.1")
       ]
       null;
   release = {
diff --git a/pkgs/development/rocq-modules/wasmcert/default.nix b/pkgs/development/rocq-modules/wasmcert/default.nix
index 454f6a63bd39..1fdb6666b239 100644
--- a/pkgs/development/rocq-modules/wasmcert/default.nix
+++ b/pkgs/development/rocq-modules/wasmcert/default.nix
@@ -30,12 +30,14 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
+        (case (lib.versions.range "9.0" "9.2") (lib.versions.range "2.4" "2.6") "2.2.1")
         (case (lib.versions.range "8.20" "9.1") (lib.versions.range "2.4" "2.5") "2.2.0")
       ]
       null;
 
   release."2.1.0".hash = "sha256-k094mxDLLeelYP+ABm+dm6Y5YrachrbhNeZhfwLHNRo=";
   release."2.2.0".hash = "sha256-GsfNpXgCG6XGqDE+bekzwZsWIHyjDTzWRuNnjCtS/88=";
+  release."2.2.1".hash = "sha256-RtJXfaX/04+BuMWjnq6PKOyNm5Ed5v/ZP71C9Q8iSVk=";
 
   mlPlugin = true;
   useDune = true;
