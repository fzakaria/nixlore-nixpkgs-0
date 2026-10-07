From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] av1an: 0.5.2 -> 0.6.0
Date: Wed, 07 Oct 2026 07:01:07 +0000
Message-ID: <571200.patch.f6bfea0e4e38@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/f6bfea0e4e381894ed0c72835119ac0c5a3eb30d
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/av1an-unwrapped/package.nix | 18 ++++++------------
 pkgs/by-name/av/av1an/package.nix           | 15 ++++++++-------
 2 files changed, 14 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/av/av1an-unwrapped/package.nix b/pkgs/by-name/av/av1an-unwrapped/package.nix
index 985f9076ccab..302ad2715a04 100644
--- a/pkgs/by-name/av/av1an-unwrapped/package.nix
+++ b/pkgs/by-name/av/av1an-unwrapped/package.nix
@@ -10,22 +10,22 @@
   pkg-config,
   rav1e,
   rustPlatform,
-  vapoursynth,
+  python3Packages,
   versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "av1an-unwrapped";
-  version = "0.5.2";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "rust-av";
     repo = "Av1an";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JwYnDl9ZSSE+dD+ZAxuN7ywqFN314Ib/9Flh52kL3do=";
+    hash = "sha256-eNkQdeBksjoJEkNwWEd8LtBSxvdinEhJgK1AaO4BntE=";
   };
 
-  cargoHash = "sha256-mxWYXujwp7tYAj9bM/ZhqbyISMjvX+AYG07otcB67pg=";
+  cargoHash = "sha256-YMLkoG8RFUpUPqmZKOCWymUxmejEzU+3hslclOYMfes=";
 
   nativeBuildInputs = [
     nasm
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     ffmpeg_7
     libgit2
-    vapoursynth
+    python3Packages.vapoursynth
   ];
 
   nativeCheckInputs = [
@@ -55,18 +55,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--bins"
   ];
 
-  # libvapoursynth-script spins up an embedded Python and runs
-  # `import vapoursynth`; without this the VSScript API fails to
-  # initialize during unit tests that exercise the vapoursynth code path.
-  preCheck = ''
-    export PYTHONPATH=${vapoursynth}/${vapoursynth.python3.sitePackages}''${PYTHONPATH:+:$PYTHONPATH}
-  '';
-
   # These unit tests load blank_1080p.mkv via core.lsmas.LWLibavSource,
   # which needs the L-SMASH Works plugin.
   checkFlags = [
     "--skip=chunk::tests::apply_photon_noise_args_with_noise"
     "--skip=scenes::tests::validate_zones_target_quality"
+    "--skip=encoder::tests::ffmpeg_probe_uses_fps_mode_passthrough"
   ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/av/av1an/package.nix b/pkgs/by-name/av/av1an/package.nix
index 10b53cb9ad4c..b146a5dece15 100644
--- a/pkgs/by-name/av/av1an/package.nix
+++ b/pkgs/by-name/av/av1an/package.nix
@@ -8,12 +8,11 @@
   libvpx,
   makeBinaryWrapper,
   mkvtoolnix-cli,
-  python3,
   rav1e,
   svt-av1,
   symlinkJoin,
   testers,
-  vapoursynth,
+  python3Packages,
   x264,
   x265,
   withAom ? true, # AV1 reference encoder
@@ -47,7 +46,7 @@ symlinkJoin {
   postBuild =
     let
       runtimePrograms = [
-        vapoursynth
+        python3Packages.vapoursynth
         (ffmpeg.override { inherit withVmaf; })
       ]
       ++ lib.optional withAom libaom
@@ -60,10 +59,8 @@ symlinkJoin {
       ++ lib.optional withX265 x265;
     in
     ''
-      wrapProgram $out/bin/av1an \
-        --prefix LD_LIBRARY_PATH : ${vapoursynth}/lib \
-        --prefix PATH : ${lib.makeBinPath runtimePrograms} \
-        --prefix PYTHONPATH : ${vapoursynth}/${python3.sitePackages}
+      wrapProgram "$out/bin/av1an" \
+        --prefix PATH : ${lib.makeBinPath runtimePrograms}
     '';
 
   passthru = {
@@ -71,6 +68,10 @@ symlinkJoin {
       package = av1an;
       inherit (av1an-unwrapped) version;
     };
+    # Make av1an a python package, so it can be added to
+    # python3.withPackages to link vapoursynth plugins
+    pythonModule = python3Packages.vapoursynth.pythonModule;
+    requiredPythonModules = [ python3Packages.vapoursynth ];
   };
 
   meta = {
