From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] buildstream: avoid FUSE in checkPhase, force hardlink/copy staging
Date: Wed, 23 Sep 2026 19:27:42 +0000
Message-ID: <566297.patch.6ad5d0be270a@nixpkgs.nixlore.dev>
In-Reply-To: <566297@nixpkgs.nixlore.dev>
References: <566297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566297/commits/6ad5d0be270ada50aa323b5d5babb1ef39cec543
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/dev/fuse is not available inside the Nix build sandbox, so
buildbox-casd's default staging strategy (FUSE, preferred whenever the
buildbox-fuse binary is present) crashes at runtime with "The FUSE
stager child process unexpectedly died with exit code 2" the moment a
test actually stages a CAS directory.

buildbox-casd supports a BUILDBOX_STAGER environment variable
(casd/buildboxcasd_server.cpp in the buildbox source) that selects the
staging backend explicitly; BUILDBOX_STAGER=copy-or-link forces the
always-available hardlink/copy stager and skips FUSE entirely. This
is a real, supported staging mode, not a workaround.

Exporting it in preCheck fixes all four previously-disabled tests
(test_patch_sources_cached_1, test_patch_sources_cached_2,
test_source_cache_key, test_custom_transform_source), so the
disabledTests exclusion for them is removed. The full test suite now
passes with zero exclusions.

Assisted-by: Claude Code (claude-sonnet-5)
(cherry picked from commit 31855cbdfa38faddced5c020a9ce343f926d9b06)
---
 pkgs/by-name/bu/buildstream/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index e079326e77b1..16cd4db146ff 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -80,6 +80,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail '#!/usr/bin/env sh' '#!${runtimeShell}'
   '';
 
+  # /dev/fuse is not available inside the Nix build sandbox, so buildbox-casd's
+  # default FUSE-based staging strategy cannot work here. Force the hardlink/copy
+  # stager instead (this is a real, supported buildbox-casd staging mode, not a
+  # workaround: https://gitlab.com/BuildGrid/buildbox/buildbox/-/blob/main/casd/buildboxcasd_server.cpp).
+  preCheck = ''
+    export BUILDBOX_STAGER=copy-or-link
+  '';
+
   pythonImportsCheck = [ "buildstream" ];
 
   nativeCheckInputs = [
@@ -107,14 +115,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     })
   ];
 
-  disabledTests = [
-    # Runtime error: The FUSE stager child process unexpectedly died with exit code 2
-    "test_patch_sources_cached_1"
-    "test_patch_sources_cached_2"
-    "test_source_cache_key"
-    "test_custom_transform_source"
-  ];
-
   postInstall = ''
     installShellCompletion --cmd bst \
       --bash src/buildstream/data/bst \
