From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-stack: install only the expected executable
Date: Sun, 22 Nov 2026 21:43:55 +0000
Message-ID: <591867.patch.c821be557173@nixpkgs.nixlore.dev>
In-Reply-To: <591867@nixpkgs.nixlore.dev>
References: <591867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591867/commits/c821be55717309d887a6de62fca1edbd62c06fbc
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6fa0e03e7123 (gh-stack: remove unexpected test binary, 2026-11-22)
changed the gh-stack build process to remove the unexpected "test"
binary *instead of* all the normal steps that happen during the stdenv
generic builder fixupPhase.  Fix that error: rather than overriding the
entire fixupPhase to delete the unexpected executable, set subPackages
to only install the gh-stack executable, and restore the normal
fixupPhase behaviour.

Temporarily unset this value in the checkPhase, as we do want the checks
to include the test executable.

Helped-by: Antoine Cotten <hello@acotten.com>
---
 pkgs/by-name/gh/gh-stack/package.nix | 30 ++++++++++++++++++----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gh/gh-stack/package.nix b/pkgs/by-name/gh/gh-stack/package.nix
index 925f61dfe920..bc55729eda94 100644
--- a/pkgs/by-name/gh/gh-stack/package.nix
+++ b/pkgs/by-name/gh/gh-stack/package.nix
@@ -32,24 +32,32 @@ buildGoModule (finalAttrs: {
     installAgentSkills
   ];
 
+  # Only install the gh-stack executable, not the test executable.
+  subPackages = [ "." ];
+
   nativeCheckInputs = [ gitMinimal ];
 
-  # some tests resolve branches through git and need to run inside a repository
-  preCheck = ''
-    git init --quiet
+  preCheck =
+    # Some tests resolve branches through git and need to run inside a
+    # repository.
+    ''
+      git init --quiet
+    ''
+    # Having subPackages set prevents some of the tests from being run, so unset
+    # it while running the check phase.
+    + ''
+      orig_subPackages="$(declare -p subPackages)"
+      unset subPackages
+    '';
+
+  # Restore the value of subPackages in case it's needed by any later phases.
+  postCheck = ''
+    eval "$orig_subpackages"
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  # By default, a "test" binary is installed in the bin directory.  That
-  # doesn't seem to be useful for end users, and can conflict with the "test"
-  # binary that some applications expect to find on the PATH as provided by
-  # coreutils or similar.
-  fixupPhase = ''
-    rm "$out"/bin/test
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
