From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.relation-algebra: init at 1.9.2
Date: Thu, 10 Dec 2026 06:19:32 +0000
Message-ID: <600179.patch.d1773e3b7fe6@nixpkgs.nixlore.dev>
In-Reply-To: <600179@nixpkgs.nixlore.dev>
References: <600179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600179/commits/d1773e3b7fe6c1f8d428517bc87c57f16f424590
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And remove unused build inputs

(cherry picked from commit b1ad34eda2b2ca9e032f8dd3e2b824d5c7770ed6)
---
 pkgs/development/rocq-modules/relation-algebra/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocq-modules/relation-algebra/default.nix b/pkgs/development/rocq-modules/relation-algebra/default.nix
index 1f654f2b4c2f..d89d7390acaf 100644
--- a/pkgs/development/rocq-modules/relation-algebra/default.nix
+++ b/pkgs/development/rocq-modules/relation-algebra/default.nix
@@ -3,8 +3,6 @@
   mkRocqDerivation,
   rocq-core,
   stdlib,
-  aac-tactics,
-  mathcomp-boot,
   version ? null,
 }:
 
@@ -19,6 +17,7 @@ mkRocqDerivation {
     in
     with lib.versions;
     lib.switch rocq-core.rocq-version [
+      (case (isEq "9.3") "1.9.2")
       (case (isEq "9.2") "1.9.1")
       (case (isEq "9.2") "1.9.0")
       (case (range "9.0" "9.2") "1.8.1")
@@ -37,6 +36,7 @@ mkRocqDerivation {
 
   releaseRev = v: if lib.versions.range "1.7.6" "1.7.9" v then "v.${v}" else "v${v}";
 
+  release."1.9.2".hash = "sha256-CXkIQbXsfpnZ43GQ3THZkQcEkwMiTdzdqpdPnbNaj9M=";
   release."1.9.1".hash = "sha256-SnSEdPajAcIgUzL0VKERXg6i+Lg2yJbNQYoJGNyfVYE=";
   release."1.9.0".hash = "sha256-VxeyxOhvyZzvJss93IFsoU/k6QinpepFUdIf8PG4V9A=";
   release."1.8.1".hash = "sha256-pVeoPt8z1StOfFu5ALCAAxKHecxVNTn9dBXt+nL5d2s=";
@@ -54,8 +54,6 @@ mkRocqDerivation {
   release."1.7.1".hash = "sha256-WWVMcR6z8rT4wzZPb8SlaVWGe7NC8gScPqawd7bltQA=";
 
   propagatedBuildInputs = [
-    aac-tactics
-    mathcomp-boot
     stdlib
   ];
 
