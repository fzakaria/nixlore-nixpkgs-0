From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apm-cli: 0.33.0 -> 0.35.0
Date: Sun, 25 Oct 2026 12:43:56 +0000
Message-ID: <578787.patch.864db4ac233c@nixpkgs.nixlore.dev>
In-Reply-To: <578787@nixpkgs.nixlore.dev>
References: <578787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578787/commits/864db4ac233c553bd55d6cd2e3f125ff137efbed
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also relax the websockets<17 pin, which broke the build with websockets 17.
apm-cli only uses websockets.sync.client, which is unchanged.

Changelog: https://github.com/microsoft/apm/releases/tag/v0.35.0

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/ap/apm-cli/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apm-cli/package.nix b/pkgs/by-name/ap/apm-cli/package.nix
index 06c22e565b03..5bacf37b110a 100644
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
@@ -26,6 +26,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail 'repo_root = current_file.parent.parent.parent.parent  # Go up to repo root' 'repo_root = Path("${placeholder "out"}/share/apm-cli")'
   '';
 
+  pythonRelaxDeps = [
+    # pinned <17; only websockets.sync.client is used, which websockets 17 still provides
+    "websockets"
+  ];
+
   pythonRemoveDeps = [
     # Not packaged in nixpkgs.
     "llm-github-models"
