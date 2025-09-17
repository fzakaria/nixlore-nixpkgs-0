From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_coqPackages.jasmin:_2025.02.0_=E2=86=92_2025.06.1?=
Date: Wed, 17 Sep 2025 07:52:32 +0000
Message-ID: <443676.patch.266277045cb2@nixpkgs.nixlore.dev>
In-Reply-To: <443676@nixpkgs.nixlore.dev>
References: <443676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443676/commits/266277045cb2e53cc62f219889ca337a659eab48
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 52b2713487fa59d74c2940c52875ef89a8c2db8c)
---
 .../coq-modules/jasmin/default.nix            | 22 ++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/coq-modules/jasmin/default.nix b/pkgs/development/coq-modules/jasmin/default.nix
index 73ee3dd6d317..45d257ccf237 100644
--- a/pkgs/development/coq-modules/jasmin/default.nix
+++ b/pkgs/development/coq-modules/jasmin/default.nix
@@ -5,10 +5,11 @@
   mathcomp,
   mathcomp-algebra-tactics,
   mathcomp-word,
+  ITree,
   version ? null,
 }:
 
-mkCoqDerivation {
+(mkCoqDerivation {
   pname = "jasmin";
   owner = "jasmin-lang";
 
@@ -18,12 +19,19 @@ mkCoqDerivation {
     lib.switch
       [ coq.version mathcomp.version ]
       [
+        {
+          cases = [
+            (range "8.20" "9.0")
+            (range "2.2" "2.4")
+          ];
+          out = "2025.06.1";
+        }
         {
           cases = [
             (range "8.19" "9.0")
             (range "2.2" "2.4")
           ];
-          out = "2025.02.0";
+          out = "2025.02.1";
         }
         {
           cases = [
@@ -36,6 +44,9 @@ mkCoqDerivation {
       null;
   releaseRev = v: "v${v}";
 
+  release."2025.06.1".sha256 = "sha256-wEL1tN0HUa1Eb7FiQOBA6sAkuonrAMdkqq8gu9/CED0=";
+  release."2025.06.0".sha256 = "sha256-XfTg7ofamzMWqmRIU1/MO+S/ieNjvNEhlgIqFrchdAQ=";
+  release."2025.02.1".sha256 = "sha256-8P2GdplB12Q0e0XdL77w3nQL1/6Xl/gQNhGTB0WX/8I=";
   release."2025.02.0".sha256 = "sha256-Jlf0+VPuYWXdWyKHKHSp7h/HuCCp4VkcrgDAmh7pi5s=";
   release."2024.07.3".sha256 = "sha256-n/X8d7ILuZ07l24Ij8TxbQzAG7E8kldWFcUI65W4r+c=";
   release."2024.07.2".sha256 = "sha256-aF8SYY5jRxQ6iEr7t6mRN3BEmIDhJ53PGhuZiJGB+i8=";
@@ -59,4 +70,9 @@ mkCoqDerivation {
       vbgl
     ];
   };
-}
+}).overrideAttrs
+  (o: {
+    propagatedBuildInputs =
+      o.propagatedBuildInputs
+      ++ lib.optional (o.version == "dev" || lib.versionAtLeast o.version "2025.06") ITree;
+  })
