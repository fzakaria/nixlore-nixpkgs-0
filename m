From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.menhir:_20240715_=E2=86=92_20250903?=
Date: Tue, 09 Sep 2025 15:02:32 +0000
Message-ID: <441484.patch.6b5eaa23f988@nixpkgs.nixlore.dev>
In-Reply-To: <441484@nixpkgs.nixlore.dev>
References: <441484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441484/commits/6b5eaa23f988abf3c9127662ab6d264d7b6b12d2
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coqPackages.MenhirLib: 20240715 → 20250903
---
 pkgs/development/coq-modules/MenhirLib/default.nix | 3 ++-
 pkgs/development/ocaml-modules/menhir/lib.nix      | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/MenhirLib/default.nix b/pkgs/development/coq-modules/MenhirLib/default.nix
index cb25e6671563..2f6640a324a9 100644
--- a/pkgs/development/coq-modules/MenhirLib/default.nix
+++ b/pkgs/development/coq-modules/MenhirLib/default.nix
@@ -18,10 +18,11 @@ let
       in
       with lib.versions;
       lib.switch coq.coq-version [
-        (case (range "8.12" "9.1") "20240715")
+        (case (range "8.12" "9.1") "20250903")
         (case (range "8.7" "8.11") "20200624")
       ] null;
     release = {
+      "20250903".sha256 = "sha256-ap1OvcvCAuqmFDwhPwMBosHs3cm5NxPW/w1J8AzWduk=";
       "20240715".sha256 = "sha256-9CSxAIm0aEXkwF+aj8u/bqLG30y5eDNz65EnohJPjzI="; # coq 8.9 - 8.20
       "20231231".sha256 = "sha256-veB0ORHp6jdRwCyDDAfc7a7ov8sOeHUmiELdOFf/QYk="; # coq 8.7 - 8.19
       "20230608".sha256 = "sha256-dUPoIUVr3gqvE5bniyQh/b37tNfRsZN8X3e99GFkyLY="; # coq 8.7 - 8.18
diff --git a/pkgs/development/ocaml-modules/menhir/lib.nix b/pkgs/development/ocaml-modules/menhir/lib.nix
index 6b63aabafd5f..f83bebbcc623 100644
--- a/pkgs/development/ocaml-modules/menhir/lib.nix
+++ b/pkgs/development/ocaml-modules/menhir/lib.nix
@@ -3,13 +3,14 @@
   buildDunePackage,
   ocaml,
   coqPackages,
-  version ? if lib.versionAtLeast ocaml.version "4.08" then "20240715" else "20231231",
+  version ? if lib.versionAtLeast ocaml.version "4.08" then "20250903" else "20231231",
 }:
 
 let
   fetched = coqPackages.metaFetch ({
     release."20231231".sha256 = "sha256-veB0ORHp6jdRwCyDDAfc7a7ov8sOeHUmiELdOFf/QYk=";
     release."20240715".sha256 = "sha256-9CSxAIm0aEXkwF+aj8u/bqLG30y5eDNz65EnohJPjzI=";
+    release."20250903".sha256 = "sha256-ap1OvcvCAuqmFDwhPwMBosHs3cm5NxPW/w1J8AzWduk=";
     releaseRev = v: "${v}";
     location = {
       domain = "gitlab.inria.fr";
