From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apm-cli: 0.33.0 -> 0.35.0
Date: Sun, 25 Oct 2026 11:09:25 +0000
Message-ID: <578751.patch.f218caf169cd@nixpkgs.nixlore.dev>
In-Reply-To: <578751@nixpkgs.nixlore.dev>
References: <578751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578751/commits/f218caf169cd0a05fd8e2db36720b899165afac7
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new pythonRelaxDeps avoids this build-time error:

    websockets<17,>=12 not satisfied by version 17.0.1
---
 pkgs/by-name/ap/apm-cli/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apm-cli/package.nix b/pkgs/by-name/ap/apm-cli/package.nix
index 06c22e565b03..c5213617f6a6 100644
--- a/pkgs/by-name/ap/apm-cli/package.nix
+++ b/pkgs/by-name/ap/apm-cli/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "apm-cli";
-  version = "0.33.0";
+  version = "0.35.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "microsoft";
     repo = "apm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MTxk7lBEoL9DRSxRxBN6BvjYAK7NOpmDVVId/4Ix8FA=";
+    hash = "sha256-bMitX/+lDi1ba+TuorfYdN5eSJb0U/vrDuEGLelDwxw=";
   };
 
   postPatch = ''
@@ -26,6 +26,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail 'repo_root = current_file.parent.parent.parent.parent  # Go up to repo root' 'repo_root = Path("${placeholder "out"}/share/apm-cli")'
   '';
 
+  pythonRelaxDeps = [
+    "websockets"
+  ];
+
   pythonRemoveDeps = [
     # Not packaged in nixpkgs.
     "llm-github-models"
