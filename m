From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] trailbase: use proper version in CLI message
Date: Tue, 29 Sep 2026 15:29:45 +0000
Message-ID: <568299.patch.af914258654f@nixpkgs.nixlore.dev>
In-Reply-To: <568299@nixpkgs.nixlore.dev>
References: <568299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568299/commits/af914258654f26743a55742ad6ca3d63b368dc81
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

which requires the `git describe` format, else the program fails to
start.
---
 pkgs/by-name/tr/trailbase/package.nix | 29 ++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
index fbaa0177a568..d6e71cbc7554 100644
--- a/pkgs/by-name/tr/trailbase/package.nix
+++ b/pkgs/by-name/tr/trailbase/package.nix
@@ -19,6 +19,7 @@
 let
   pnpm = pnpm_11;
 in
+
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "trailbase";
   version = "0.33.22";
@@ -29,10 +30,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "trailbaseio";
     repo = "trailbase";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RG3/JvsIyOxT6E/yxNvpmnaUAhhImnQY2U9tDbiEr48=";
+    hash = "sha256-VfLmV5vjdUoR3M5hnzTbET69fw9bTNQaxekWZaUPX+M=";
     fetchSubmodules = true;
+    fetchTags = true; # required for `git describe`. implies `leaveDotGit`
+    postFetch = ''
+      pushd $out
+      git describe --tags --match=v* --long > describe.txt
+      rm -rf .git
+      popd
+    '';
   };
 
+  postPatch = ''
+    # `trail --version` prints the git tag, but we remove `.git` from fetchFromGitHub
+    substituteInPlace crates/build/src/version.rs \
+      --replace-fail \
+        'get_output("git", &["describe", "--tags", "--match=v*", "--long"])' \
+        "Some(\"$(cat describe.txt)\".to_string())"
+  '';
+
   cargoHash = "sha256-JDeIqUKKNdVqtjKl/3RTCfbOycIhJzOtORCU2pEssP8=";
 
   patches = [ ./skip-pnpm-install.patch ];
@@ -72,13 +88,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ geos ];
 
-  postPatch = ''
-    # `trail --version` prints the git tag. fetchFromGitHub has no .git.
-    substituteInPlace crates/build/src/version.rs \
-      --replace-fail 'get_output("git", &["describe", "--tags", "--match=v*", "--long"])' \
-      'Some("v${finalAttrs.version}".to_string())'
-  '';
-
   cargoBuildFlags = [
     "--bin"
     "trail"
@@ -107,7 +116,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       imports = [ (lib.modules.importApply ./service.nix { }) ];
       trailbase.package = lib.mkDefault finalAttrs.finalPackage;
     };
-    updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+    updateScript = nix-update-script {
+      extraArgs = [ "--use-github-releases" ];
+    };
   };
 
   meta = {
