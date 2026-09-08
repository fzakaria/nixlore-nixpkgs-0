From: "Stefan Lendl" <git@stfl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mcap-cli: 0.0.62 -> 0.4.0
Date: Tue, 08 Sep 2026 20:39:04 +0000
Message-ID: <561410.patch.cee0ab162399@nixpkgs.nixlore.dev>
In-Reply-To: <561410@nixpkgs.nixlore.dev>
References: <561410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561410/commits/cee0ab16239973a08c06e819d36b69a6bbc421b6
X-GitHub-Login: stfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/foxglove/mcap/releases/tag/releases/mcap-cli/v0.4.0

Assisted-by: Claude Code (Claude Sonnet 5.5, claude-sonnet-5-5)
---
 pkgs/by-name/mc/mcap-cli/package.nix | 93 +++++++++++++++-------------
 1 file changed, 49 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/mc/mcap-cli/package.nix b/pkgs/by-name/mc/mcap-cli/package.nix
index cfb53196f8d9..9512ed3b65ca 100644
--- a/pkgs/by-name/mc/mcap-cli/package.nix
+++ b/pkgs/by-name/mc/mcap-cli/package.nix
@@ -1,64 +1,63 @@
 {
-  stdenv,
   lib,
-  buildGoModule,
+  stdenv,
   buildPackages,
+  rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  pkg-config,
+  sqlite,
+  zstd,
   nix-update-script,
 }:
-let
-  version = "0.0.62";
-in
-buildGoModule {
 
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mcap-cli";
-
-  inherit version;
+  version = "0.4.0";
 
   src = fetchFromGitHub {
-    repo = "mcap";
     owner = "foxglove";
-    rev = "releases/mcap-cli/v${version}";
-    hash = "sha256-lVTL+pa+gTPQWj7+RmaJUIdfOlPhlGtHujBalR+GDsI=";
+    repo = "mcap";
+    tag = "releases/mcap-cli/v${finalAttrs.version}";
+    hash = "sha256-JHQwbrLkzlBO78cHcUJ/LcnF0lOAcn9JWPIWrkHKnQk=";
   };
 
-  vendorHash = "sha256-Q1TjUlS7+fV2HBQk108c+o/9IRpDc9C8jzBk048Mkig=";
+  cargoHash = "sha256-Iun3xsMWrFb/xa1NXceOej0l9ErM+LxxoJRQfRkxsCA=";
 
-  nativeBuildInputs = [
-    installShellFiles
-  ];
+  # The repository root is a Cargo workspace of the `mcap` library and this CLI;
+  # build and test only the CLI member.
+  buildAndTestSubdir = "rust/cli";
 
-  modRoot = "go/cli/mcap";
-
-  tags = [
-    "sqlite_omit_load_extension"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "netgo"
-    "osusergo"
+  # The tests these skip read fixtures under testdata/ and tests/conformance/data/, which
+  # are Git LFS objects: a source tarball carries the pointer files, not the payload.
+  # https://github.com/foxglove/mcap/issues/895
+  checkFlags = [
+    "--skip=commands::cat::tests::cat_falls_back_for_summary_channel_with_in_chunk_schema"
+    "--skip=commands::cat::tests::cat_indexed_applies_topic_filter_to_chunk_local_channels"
+    "--skip=commands::cat::tests::cat_indexed_reads_chunk_index_without_message_indexes_and_in_chunk_channels"
+    "--skip=commands::cat::tests::cat_indexed_reads_message_index_with_in_chunk_channels"
+    "--skip=commands::cat::tests::chunk_local_channels_keep_remote_topic_plan_conservative"
+    "--skip=commands::convert::ros1_bag::tests::convert_real_bz2_ros1_bag_fixture"
+    "--skip=commands::convert::ros1_bag::tests::convert_real_uncompressed_ros1_bag_fixture"
+    "--skip=commands::convert::ros2_db3::tests::converts_iron_talker_db3_with_embedded_schemas"
+    "--skip=commands::convert::ros2_db3::tests::rejects_humble_talker_db3_without_embedded_schemas"
+    "--skip=commands::convert::ros2_db3::tests::rejects_humble_talker_db3_without_truncating_existing_output"
+    "--skip=commands::convert::tests::convert_command_handles_noetic_generated_ros1_bags"
   ];
 
-  ldflags = [ "-X github.com/foxglove/mcap/go/cli/mcap/cmd.Version=${version}" ];
-
-  env = {
-    CGO_ENABLED = "1";
-    GOWORK = "off";
-  };
-
-  # copy the local versions of the workspace modules
-  postConfigure = ''
-    chmod -R u+w vendor
-    rm -rf vendor/github.com/foxglove/mcap/go/{mcap,ros}
-    cp -r ../../{mcap,ros} vendor/github.com/foxglove/mcap/go
-  '';
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
 
-  checkFlags = [
-    # requires git-lfs and network
-    # https://github.com/foxglove/mcap/issues/895
-    "-skip=TestCat|TestInfo|TestRequiresDuplicatedSchemasForIndexedMessages|TestPassesIndexedMessagesWithRepeatedSchemas|TestSortFile"
+  buildInputs = [
+    sqlite
+    zstd
   ];
 
+  # Completions come out of the built binary, so a cross build needs an emulator to
+  # run it. Guarding on emulatorAvailable rather than canExecute keeps all three
+  # shells installed when one exists, and skips them only when none does.
   postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
     let
       emulator = stdenv.hostPlatform.emulator buildPackages;
@@ -70,18 +69,24 @@ buildGoModule {
         --zsh <(${emulator} $out/bin/mcap completion zsh)
     ''
   );
-  passthru = {
-    updateScript = nix-update-script { };
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--use-github-releases"
+      "--version-regex"
+      "releases/mcap-cli/v(.*)"
+    ];
   };
 
   meta = {
     description = "MCAP CLI tool to inspect and fix MCAP files";
     homepage = "https://github.com/foxglove/mcap";
+    changelog = "https://github.com/foxglove/mcap/releases/tag/releases/mcap-cli/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       therishidesai
+      stfl
     ];
     mainProgram = "mcap";
   };
-
-}
+})
