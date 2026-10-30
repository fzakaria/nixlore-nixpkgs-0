From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.litellm: 1.106.4 -> 1.106.6
Date: Fri, 30 Oct 2026 19:46:10 +0000
Message-ID: <581105.patch.5cf353aaf568@nixpkgs.nixlore.dev>
In-Reply-To: <581105@nixpkgs.nixlore.dev>
References: <581105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581105/commits/5cf353aaf5680d44413b1bbbe2b41825b0097958
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BerriAI/litellm/compare/v1.106.4...v1.106.6

Changelog: https://github.com/BerriAI/litellm/releases/tag/v1.106.6
---
 .../python-modules/litellm/default.nix          | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index 83bcd00c813d..1027bf4be94c 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -21,6 +21,7 @@
   fastapi-sso,
   fastuuid,
   fetchFromGitHub,
+  fetchpatch2,
   filelock,
   google-cloud-iam,
   google-cloud-kms,
@@ -78,14 +79,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "litellm";
-  version = "1.106.4";
+  version = "1.106.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BerriAI";
     repo = "litellm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i/f/GLAfKjpsmKdzghA5DGpGd87BJkbKqCS4CZuCtx0=";
+    hash = "sha256-0fgMRYOqCQJuoH7UHyuTmB89Kpu3wTb5Rv5xW+kvcPA=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -108,6 +109,18 @@ buildPythonPackage (finalAttrs: {
   patches = [
     # fix import race when offline
     ./model-cost-map-retry-wait-for-import.patch
+    (fetchpatch2 {
+      # fix: support Python 3.15
+      url = "https://github.com/BerriAI/litellm/pull/48359.patch?full_index=1";
+      hash = "sha256-VTj6ak0UfJZXw+mLVaP/i0xaY/u3WunY/9dO/sXJmW0=";
+      includes = [ "pyproject.toml" ];
+    })
+    (fetchpatch2 {
+      # build: allow filelock 4.x and sync package metadata
+      url = "https://github.com/BerriAI/litellm/pull/49137.patch?full_index=1";
+      hash = "sha256-zgljfII+N22BsZ2KI9vz+23yAxYEA3bZbvUvF7gJBHE=";
+      includes = [ "pyproject.toml" ];
+    })
   ];
 
   postPatch = ''
