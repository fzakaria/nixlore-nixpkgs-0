From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] omniroute: 3.8.54 -> 3.8.54-hotfix.1
Date: Sat, 05 Dec 2026 00:12:30 +0000
Message-ID: <597727.patch.82cbf425d221@nixpkgs.nixlore.dev>
In-Reply-To: <597727@nixpkgs.nixlore.dev>
References: <597727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597727/commits/82cbf425d221f3ae388c2781566ce36d481e13dd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only change according to changelog:
fix(antigravity): stop excluding every Gemini 4 model on accounts without Argon. Google retired Gemini 3.8 Flash on 2026-12-01, and 3.8.54 excluded all `gemini-4*` models on accounts without Argon, which left those Antigravity accounts with no usable model. Only the legacy pair is excluded now, and an operator's own exclusions survive refreshes.

Diff: https://github.com/cheaper-inference/OmniRoute/compare/v3.8.54...v3.8.54-hotfix.1
(cherry picked from commit 1af5943e73470cca1c7b939e2f12ccfc70c6f2ba)
---
 pkgs/by-name/om/omniroute/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omniroute/package.nix b/pkgs/by-name/om/omniroute/package.nix
index 5604adcef8fa..99da79e8e208 100644
--- a/pkgs/by-name/om/omniroute/package.nix
+++ b/pkgs/by-name/om/omniroute/package.nix
@@ -20,7 +20,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "omniroute";
-  version = "3.8.54";
+  version = "3.8.54-hotfix.1";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
     owner = "cheaper-inference";
     repo = "OmniRoute";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KDxELGSEZx33UPTykC2Fh5t3BAvrcCoSWwEiA1qEuvc=";
+    hash = "sha256-HQ3T9D36Ln7uhqI+3Ne7ltUzA7SIRAowVg1Nk71Touc=";
   };
 
   patches = [
@@ -42,7 +42,7 @@ buildNpmPackage (finalAttrs: {
   ];
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-j4FY5YaIN+PqI1BurtfI5DRdQif3tKIsTpthOo+7A/Q=";
+  npmDepsHash = "sha256-d2vCtoU8RF3ctDsE6i3WgJSSVVfkAKNT8xRsrQOQ8A8=";
 
   env = {
     # Prevent onnxruntime-node to download GPU support files
