From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] inform7: 6M62 -> 10.1.2
Date: Mon, 07 Dec 2026 13:24:02 +0000
Message-ID: <598764.patch.a77bf4e3245c@nixpkgs.nixlore.dev>
In-Reply-To: <598764@nixpkgs.nixlore.dev>
References: <598764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598764/commits/a77bf4e3245cca12e8731289b25ffa6d29a7d451
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 doc/release-notes/rl-2705.section.md          |   4 +
 .../fix-assimilation-point-scope.patch        |  29 ++++
 pkgs/by-name/in/inform7/package.nix           | 136 ++++++++++++++----
 3 files changed, 138 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/in/inform7/fix-assimilation-point-scope.patch

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f1c47776f5a8..6691327aa14d 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -22,6 +22,10 @@
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
+- `inform7` has been updated from 6M62 to 10.1.2 and is now built from source.
+  The `i7` command no longer exists upstream; use `inform7` to compile projects and `inblorb` to package releases.
+  See the [upstream release notes](https://github.com/ganelson/inform/releases/tag/v10.1.2).
+
 - `rauthy` has been updated from 0.37 to 0.38, which contains breaking changes. See the [upstream changelog](https://github.com/sebadob/rauthy/releases/tag/v0.38.0) for more details.
 
 - `secretive` has been updated from 3.0.4 to 4.0.0, which requires macOS 15 or later. See the [upstream release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0).
diff --git a/pkgs/by-name/in/inform7/fix-assimilation-point-scope.patch b/pkgs/by-name/in/inform7/fix-assimilation-point-scope.patch
new file mode 100644
index 000000000000..6dc325f4e7a6
--- /dev/null
+++ b/pkgs/by-name/in/inform7/fix-assimilation-point-scope.patch
@@ -0,0 +1,29 @@
+diff --git a/inter/pipeline-module/Chapter 3/Parsing Stages.w b/inter/pipeline-module/Chapter 3/Parsing Stages.w
+index 65dc345..1624df4 100644
+--- a/inter/pipeline-module/Chapter 3/Parsing Stages.w	
++++ b/inter/pipeline-module/Chapter 3/Parsing Stages.w	
+@@ -33,6 +33,7 @@ int ParsingStages::run_load_kit_source(pipeline_step *step) {
+ 	inter_package *main_package = LargeScale::main_package(I);
+ 	@<Create a module to hold the Inter read in from this kit@>;
+ 	simple_tangle_docket docket;
++	inter_bookmark assimilation_point;
+ 	@<Make a suitable simple tangler docket@>;
+ 	SimpleTangler::tangle_web(&docket);
+ 	return TRUE;
+@@ -75,6 +76,7 @@ typedef struct rpi_state {
+ int ParsingStages::run_parse_insertions(pipeline_step *step) {
+ 	inter_tree *I = step->ephemera.tree;
+ 	simple_tangle_docket docket;
++	inter_bookmark assimilation_point;
+ 	@<Make a suitable simple tangler docket@>;
+ 	rpi_state rpis;
+ 	rpis.docket = &docket;
+@@ -114,7 +116,7 @@ in |K/Sections|.
+ 	inter_package *assimilation_package =
+ 		step->pipeline->ephemera.assimilation_modules[step->tree_argument];
+ 	if (assimilation_package == NULL) assimilation_package = LargeScale::main_package(I);
+-	inter_bookmark assimilation_point =
++	assimilation_point =
+ 		InterBookmark::at_end_of_this_package(assimilation_package);
+ 	docket = SimpleTangler::new_docket(
+ 		&(ParsingStages::receive_raw),
diff --git a/pkgs/by-name/in/inform7/package.nix b/pkgs/by-name/in/inform7/package.nix
index 72c8520aea40..34940155b71a 100644
--- a/pkgs/by-name/in/inform7/package.nix
+++ b/pkgs/by-name/in/inform7/package.nix
@@ -1,49 +1,123 @@
 {
   lib,
   stdenv,
-  fetchzip,
-  coreutils,
-  perl,
-  gnutar,
-  gzip,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  rsync,
+  versionCheckHook,
 }:
+
 let
-  version = "6M62";
+  # Literate-programming tool that Inform is written in.
+  inweb = fetchFromGitHub {
+    owner = "ganelson";
+    repo = "inweb";
+    tag = "v7.2.0";
+    hash = "sha256-kgyMzqGyZ1aihx8f9OCFOd2dlAUhUp98ni4rcgNrPq0=";
+  };
+
+  # Test runner; Inform's build uses it to compile the kits.
+  intest = fetchFromGitHub {
+    owner = "ganelson";
+    repo = "intest";
+    tag = "v2.1.0";
+    hash = "sha256-inihQiuGAwSPR9wl/+W3LdrAopfOanUcsYL0kNDGshc=";
+  };
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "inform7";
-  inherit version;
-  buildInputs = [
-    perl
-    coreutils
-    gnutar
-    gzip
-  ];
-  src = fetchzip {
-    url = "http://inform7.com/download/content/6M62/I7_6M62_Linux_all.tar.gz";
-    sha256 = "0bk0pfymvsn1g8ci0pfdw7dgrlzb232a8pc67y2xk6zgpf3m41vj";
+  version = "10.1.2";
+
+  src = fetchFromGitHub {
+    owner = "ganelson";
+    repo = "inform";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EkUTQNm0Hetk7IHxF44aZCZyCRfNEMzdQQ0AwrjHXP8=";
   };
-  preConfigure = "touch Makefile.PL";
-  buildPhase = "";
-  installPhase = ''
-    mkdir -p $out
-    pushd $src
-    ./install-inform7.sh --prefix $out
+
+  patches = [
+    # Backport of https://github.com/ganelson/inform/commit/eabc31edfb5cdce2daa1967a896d6a2795e6a09e
+    # inter keeps a pointer to a stack variable after its scope ends; this crashes on darwin.
+    ./fix-assimilation-point-scope.patch
+  ];
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    rsync
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Inform expects inweb and intest next to its own source directory.
+  postUnpack = ''
+    cp -r ${inweb} inweb
+    cp -r ${intest} intest
+    chmod -R u+w inweb intest
+  '';
+
+  # Let the compiler wrapper choose the target.
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace ../inweb/Materials/platforms/*macosarm.mk* \
+      --replace-fail '-target arm64-apple-macos11 ' ""
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pushd ..
+    bash inweb/scripts/first.sh ${if stdenv.hostPlatform.isDarwin then "macosarm" else "linux"}
+    bash intest/scripts/first.sh
     popd
+    bash scripts/first.sh
+
+    runHook postBuild
+  '';
+
+  installFlags = [
+    "INTEGRATION=1"
+    "BUILTINCOMPS=${placeholder "out"}/libexec/inform7"
+    "INTERNAL=${placeholder "out"}/share/inform7/Internal"
+    "INBLORBNAME=inblorb"
+    "INFORM6NAME=inform6"
+    "INFORM7NAME=inform7"
+    "INTESTNAME=intest"
+    "BUILTINHTML=${placeholder "out"}/share/doc/inform7"
+    "BUILTINHTMLINNER=${placeholder "out"}/share/doc/inform7"
+    "INDOCOPTS=-to ${placeholder "out"}/share/doc/inform7 website"
+  ];
+
+  installTargets = [ "forceintegration" ];
+
+  postInstall = ''
+    makeWrapper $out/libexec/inform7/inform7 $out/bin/inform7 \
+      --add-flags "-internal $out/share/inform7/Internal"
+    ln -s $out/libexec/inform7/inblorb $out/bin/inblorb
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+  doInstallCheck = true;
+
+  # The kits are built with inter, whose failures the makefile ignores.
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    mkdir -p Test.inform/Source
+    echo 'The Lab is a room.' > Test.inform/Source/story.ni
+    $out/bin/inform7 -project Test.inform -no-census-update
+    $out/libexec/inform7/inform6 -E2 -w -G Test.inform/Build/auto.inf test.ulx
 
-    substituteInPlace "$out/bin/i7" \
-      --replace "/usr/bin/perl" "${perl}/bin/perl"
+    runHook postInstallCheck
   '';
 
   meta = {
     description = "Design system for interactive fiction";
-    mainProgram = "i7";
-    homepage = "http://inform7.com/";
+    homepage = "https://ganelson.github.io/inform-website/";
+    changelog = "https://github.com/ganelson/inform/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.artistic2;
+    mainProgram = "inform7";
     maintainers = [ ];
     platforms = lib.platforms.unix;
-    # never built on aarch64-darwin since first introduction in nixpkgs
-    broken =
-      stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
   };
-}
+})
