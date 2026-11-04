From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.litellm: 1.106.6 -> 1.108.0
Date: Wed, 04 Nov 2026 11:46:22 +0000
Message-ID: <583162.patch.cb134ada64b7@nixpkgs.nixlore.dev>
In-Reply-To: <583162@nixpkgs.nixlore.dev>
References: <583162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583162/commits/cb134ada64b72576705daa0184592e2ef7aa4f92
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BerriAI/litellm/compare/v1.106.6...v1.108.0

Changelog: https://github.com/BerriAI/litellm/releases/tag/v1.108.0
---
 .../litellm-proxy-extras/default.nix          |  2 +-
 .../python-modules/litellm/default.nix        | 19 +++----------------
 2 files changed, 4 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/litellm-proxy-extras/default.nix b/pkgs/development/python-modules/litellm-proxy-extras/default.nix
index e8a09c06c6af..c7f5310fa34c 100644
--- a/pkgs/development/python-modules/litellm-proxy-extras/default.nix
+++ b/pkgs/development/python-modules/litellm-proxy-extras/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "litellm-proxy-extras";
-  version = "0.4.108";
+  version = "0.4.110";
   pyproject = true;
 
   inherit (litellm) src;
diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index 887d4c1e2388..5446b40fc447 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -21,7 +21,6 @@
   fastapi-sso,
   fastuuid,
   fetchFromGitHub,
-  fetchpatch2,
   filelock,
   google-cloud-iam,
   google-cloud-kms,
@@ -79,14 +78,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "litellm";
-  version = "1.106.6";
+  version = "1.108.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BerriAI";
     repo = "litellm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0fgMRYOqCQJuoH7UHyuTmB89Kpu3wTb5Rv5xW+kvcPA=";
+    hash = "sha256-n30jJ/pDhCAhLTJuDOS+z8cXnvvVYkn4ETxVVR5uZuI=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -103,24 +102,12 @@ buildPythonPackage (finalAttrs: {
       src
       cargoRoot
       ;
-    hash = "sha256-Qf6LV9p6Acy1wewcqrSvJf7CMyus94CNqWtq2CMALso=";
+    hash = "sha256-2Hok5ZKrpeyW/KuXdOuVB/vAdxdk4R6bamcqVQoCRmA=";
   };
 
   patches = [
     # fix import race when offline
     ./model-cost-map-retry-wait-for-import.patch
-    (fetchpatch2 {
-      # fix: support Python 3.15
-      url = "https://github.com/BerriAI/litellm/pull/48359.patch?full_index=1";
-      hash = "sha256-VTj6ak0UfJZXw+mLVaP/i0xaY/u3WunY/9dO/sXJmW0=";
-      includes = [ "pyproject.toml" ];
-    })
-    (fetchpatch2 {
-      # build: allow filelock 4.x and sync package metadata
-      url = "https://github.com/BerriAI/litellm/pull/49137.patch?full_index=1";
-      hash = "sha256-zgljfII+N22BsZ2KI9vz+23yAxYEA3bZbvUvF7gJBHE=";
-      includes = [ "pyproject.toml" ];
-    })
   ];
 
   postPatch = ''
