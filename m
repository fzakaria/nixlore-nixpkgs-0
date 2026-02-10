From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.stdlib: 9.1.0 -> 9.2.0
Date: Tue, 10 Feb 2026 13:18:57 +0000
Message-ID: <489083.patch.396f67f97317@nixpkgs.nixlore.dev>
In-Reply-To: <489083@nixpkgs.nixlore.dev>
References: <489083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489083/commits/396f67f97317977f4b28a94a769b6da1fecc521b
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/Cheerios/default.nix          | 2 +-
 pkgs/development/coq-modules/CoLoR/default.nix             | 2 ++
 pkgs/development/coq-modules/InfSeqExt/default.nix         | 2 +-
 pkgs/development/coq-modules/MenhirLib/default.nix         | 2 +-
 pkgs/development/coq-modules/StructTact/default.nix        | 2 +-
 pkgs/development/coq-modules/ceres/default.nix             | 2 +-
 pkgs/development/coq-modules/coq-record-update/default.nix | 2 +-
 pkgs/development/coq-modules/coqutil/default.nix           | 2 +-
 pkgs/development/coq-modules/paco/default.nix              | 2 +-
 pkgs/development/rocq-modules/bignums/default.nix          | 3 ++-
 pkgs/development/rocq-modules/parseque/default.nix         | 2 +-
 pkgs/development/rocq-modules/stdlib/default.nix           | 2 ++
 12 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/coq-modules/Cheerios/default.nix b/pkgs/development/coq-modules/Cheerios/default.nix
index f96d85ac4fda..a3333e2b362f 100644
--- a/pkgs/development/coq-modules/Cheerios/default.nix
+++ b/pkgs/development/coq-modules/Cheerios/default.nix
@@ -16,7 +16,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.version [
-      (case (range "8.14" "9.1") "20230107")
+      (case (range "8.14" "9.2") "20230107")
       (case (range "8.6" "8.16") "20200201")
     ] null;
   release."20230107".rev = "bad8ad2476e14df6b5a819b7aaddc27a7c53fb69";
diff --git a/pkgs/development/coq-modules/CoLoR/default.nix b/pkgs/development/coq-modules/CoLoR/default.nix
index 73877bca1884..34fc195194db 100644
--- a/pkgs/development/coq-modules/CoLoR/default.nix
+++ b/pkgs/development/coq-modules/CoLoR/default.nix
@@ -16,6 +16,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.version [
+      (case (range "9.0" "9.2") "1.8.6")
       (case (range "8.14" "9.1") "1.8.5")
       (case (range "8.12" "8.16") "1.8.2")
       (case (range "8.10" "8.11") "1.7.0")
@@ -23,6 +24,7 @@ mkCoqDerivation {
       (case (range "8.6" "8.7") "1.4.0")
     ] null;
 
+  release."1.8.6".sha256 = "sha256-EgqJUf82FbPkfL4ZmQIP/73IoFhfQGkeUeaKV3KQ/fA=";
   release."1.8.5".sha256 = "sha256-zKAyj6rKAasDF+iKExmpVHMe2WwgAwv2j1mmiVAl7ys=";
   release."1.8.4".sha256 = "sha256-WlRiaLgnFFW5AY0z6EzdP1mevNe1GHsik6wULJLN4k0=";
   release."1.8.3".sha256 = "sha256-mMUzIorkQ6WWQBJLk1ioUNwAdDdGHJyhenIvkAjALVU=";
diff --git a/pkgs/development/coq-modules/InfSeqExt/default.nix b/pkgs/development/coq-modules/InfSeqExt/default.nix
index bcdb616c00af..fd8174dccd4a 100644
--- a/pkgs/development/coq-modules/InfSeqExt/default.nix
+++ b/pkgs/development/coq-modules/InfSeqExt/default.nix
@@ -16,7 +16,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.version [
-      (case (range "8.9" "9.1") "20230107")
+      (case (range "8.9" "9.2") "20230107")
       (case (range "8.5" "8.16") "20200131")
     ] null;
   release."20230107".rev = "601e89ec019501c48c27fcfc14b9a3c70456e408";
diff --git a/pkgs/development/coq-modules/MenhirLib/default.nix b/pkgs/development/coq-modules/MenhirLib/default.nix
index 2f6640a324a9..27418c8920ea 100644
--- a/pkgs/development/coq-modules/MenhirLib/default.nix
+++ b/pkgs/development/coq-modules/MenhirLib/default.nix
@@ -18,7 +18,7 @@ let
       in
       with lib.versions;
       lib.switch coq.coq-version [
-        (case (range "8.12" "9.1") "20250903")
+        (case (range "8.12" "9.2") "20250903")
         (case (range "8.7" "8.11") "20200624")
       ] null;
     release = {
diff --git a/pkgs/development/coq-modules/StructTact/default.nix b/pkgs/development/coq-modules/StructTact/default.nix
index 93fd3d92d270..a20381a36662 100644
--- a/pkgs/development/coq-modules/StructTact/default.nix
+++ b/pkgs/development/coq-modules/StructTact/default.nix
@@ -16,7 +16,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.coq-version [
-      (case (range "8.9" "9.1") "20230107")
+      (case (range "8.9" "9.2") "20230107")
       (case (range "8.6" "8.16") "20210328")
       (case (range "8.5" "8.13") "20181102")
     ] null;
diff --git a/pkgs/development/coq-modules/ceres/default.nix b/pkgs/development/coq-modules/ceres/default.nix
index f461a34d898b..e65559695786 100644
--- a/pkgs/development/coq-modules/ceres/default.nix
+++ b/pkgs/development/coq-modules/ceres/default.nix
@@ -19,7 +19,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.version [
-      (case (range "8.14" "9.1") "0.4.1")
+      (case (range "8.14" "9.2") "0.4.1")
       (case (range "8.8" "8.16") "0.4.0")
     ] null;
   release."0.4.1".sha256 = "sha256-9vyk8/8IVsqNyhw3WPzl8w3L9Wu7gfaMVa3n2nWjFiA=";
diff --git a/pkgs/development/coq-modules/coq-record-update/default.nix b/pkgs/development/coq-modules/coq-record-update/default.nix
index f703be52642b..dfc49aaf7344 100644
--- a/pkgs/development/coq-modules/coq-record-update/default.nix
+++ b/pkgs/development/coq-modules/coq-record-update/default.nix
@@ -15,7 +15,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.coq-version [
-      (case (range "8.14" "9.1") "0.3.6")
+      (case (range "8.14" "9.2") "0.3.6")
       (case (range "8.10" "9.1") "0.3.4")
     ] null;
   release."0.3.6".sha256 = "sha256-Sd9cmRPb/0MDlR9mzbFrrF9ifP/2vd0KG6u5fGOydds=";
diff --git a/pkgs/development/coq-modules/coqutil/default.nix b/pkgs/development/coq-modules/coqutil/default.nix
index 0fd659c2d098..031eb1f8cb86 100644
--- a/pkgs/development/coq-modules/coqutil/default.nix
+++ b/pkgs/development/coq-modules/coqutil/default.nix
@@ -18,7 +18,7 @@
       inherit (lib.versions) range;
     in
     lib.switch coq.version [
-      (case (range "9.0" "9.1") "0.0.7")
+      (case (range "9.0" "9.2") "0.0.7")
       (case (range "8.18" "8.20") "0.0.6")
       (case (range "8.17" "8.20") "0.0.5")
     ] null;
diff --git a/pkgs/development/coq-modules/paco/default.nix b/pkgs/development/coq-modules/paco/default.nix
index e9263d78e392..2fcd5993cd1c 100644
--- a/pkgs/development/coq-modules/paco/default.nix
+++ b/pkgs/development/coq-modules/paco/default.nix
@@ -16,7 +16,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.coq-version [
-      (case (range "8.14" "9.1") "4.2.3")
+      (case (range "8.14" "9.2") "4.2.3")
       (case (isEq "8.13") "4.2.2")
       (case (range "8.12" "8.17") "4.1.2")
       (case (range "8.9" "8.13") "4.1.1")
diff --git a/pkgs/development/rocq-modules/bignums/default.nix b/pkgs/development/rocq-modules/bignums/default.nix
index 4cd0e59ab0df..a3d6f931d6e0 100644
--- a/pkgs/development/rocq-modules/bignums/default.nix
+++ b/pkgs/development/rocq-modules/bignums/default.nix
@@ -16,11 +16,12 @@ mkRocqDerivation {
     in
     with lib.versions;
     lib.switch rocq-core.rocq-version [
-      (case (range "9.0" "9.1") "9.0.0+rocq${rocq-core.rocq-version}")
+      (case (range "9.0" "9.2") "9.0.0+rocq${rocq-core.rocq-version}")
     ] null;
 
   release."9.0.0+rocq9.0".sha256 = "sha256-ctnwpyNVhryEUA5YEsAImrcJsNMhtBgDSOz+z5Z4R78=";
   release."9.0.0+rocq9.1".sha256 = "sha256-MSjlfJs3JOakuShOj+isNlus0bKlZ+rkvzRoKZQK5RQ=";
+  release."9.0.0+rocq9.2".sha256 = "sha256-XQIx3MjmPgRsFMJiD1DR+FWkmO4J86tQ5fDuPHcjf+A=";
   releaseRev = v: "v${v}";
 
   mlPlugin = true;
diff --git a/pkgs/development/rocq-modules/parseque/default.nix b/pkgs/development/rocq-modules/parseque/default.nix
index 584276ccc818..1c300cf17e22 100644
--- a/pkgs/development/rocq-modules/parseque/default.nix
+++ b/pkgs/development/rocq-modules/parseque/default.nix
@@ -17,7 +17,7 @@ mkRocqDerivation {
       [ rocq-core.rocq-version ]
       [
         {
-          cases = [ (lib.versions.range "9.0" "9.1") ];
+          cases = [ (lib.versions.range "9.0" "9.2") ];
           out = "0.3.0";
         }
       ]
diff --git a/pkgs/development/rocq-modules/stdlib/default.nix b/pkgs/development/rocq-modules/stdlib/default.nix
index a743f9542079..c7cbff5a5ce1 100644
--- a/pkgs/development/rocq-modules/stdlib/default.nix
+++ b/pkgs/development/rocq-modules/stdlib/default.nix
@@ -18,11 +18,13 @@ mkRocqDerivation {
     in
     with lib.versions;
     lib.switch rocq-core.version [
+      (case (range "9.2" "9.2") "9.1.0")
       (case (range "9.0" "9.1") "9.0.0")
     ] null;
   releaseRev = v: "V${v}";
 
   release."9.0.0".sha256 = "sha256-2l7ak5Q/NbiNvUzIVXOniEneDXouBMNSSVFbD1Pf8cQ=";
+  release."9.1.0".sha256 = "sha256-D/kCMsJDg5OnP37GhvXIr2Fi/xCbgCCzoikKx5rL6p4=";
 
   mlPlugin = true;
 
