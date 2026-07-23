From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitizen: 4.13.9 -> 4.16.4
Date: Thu, 23 Jul 2026 10:27:58 +0000
Message-ID: <544829.patch.3a4d5daa0c8c@nixpkgs.nixlore.dev>
In-Reply-To: <544829@nixpkgs.nixlore.dev>
References: <544829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544829/commits/3a4d5daa0c8ce7058fa2c9bac7f22e0019f8d15f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/commitizen-tools/commitizen/releases/tag/v4.16.4

Refresh the uv_build postPatch match for upstream pyproject.toml.

Add git to the wrapped runtime PATH because commitizen 4.16.4 now invokes git directly during config discovery, which is reached by cz version.

Assisted-by: OpenAI Codex (GPT-5)
(cherry picked from commit 7c284298731bffda8df711307f17218e0d5ee105)
---
 pkgs/by-name/co/commitizen/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
index 9bbdda3ad1bd..8eb4bf5fb525 100644
--- a/pkgs/by-name/co/commitizen/package.nix
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -12,19 +12,19 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "commitizen";
-  version = "4.13.9";
+  version = "4.16.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "commitizen-tools";
     repo = "commitizen";
     tag = "v${version}";
-    hash = "sha256-bT154qRnZCf3StYs+acv4Be/SUCA5ovGjY/j2EDmUEc=";
+    hash = "sha256-lVc1Kdy/IWRa8uoPZfOSSa379bDDknE3dpm0U7DVv0s=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build >= 0.9.17, <0.10.0" "uv-build"
+      --replace-fail "uv_build >= 0.9.17, <0.12" "uv-build"
   '';
 
   pythonRelaxDeps = [
@@ -54,6 +54,13 @@ python3Packages.buildPythonPackage rec {
     tomlkit
   ];
 
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ gitMinimal ])
+  ];
+
   nativeCheckInputs = [
     gitMinimal
     versionCheckHook
