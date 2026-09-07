From: "Byte Flavour" <synapse@byteflavour.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] protoc-gen-js: 3.21.4 -> 4.0.2
Date: Mon, 07 Sep 2026 21:39:44 +0000
Message-ID: <561044.patch.edc0da6c57d8@nixpkgs.nixlore.dev>
In-Reply-To: <561044@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044/commits/edc0da6c57d8e4625479e46ce8a457ece2265757
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/protocolbuffers/protobuf-javascript/releases/tag/v4.0.2

4.0.0 switched the build from WORKSPACE to bzlmod, which needs three
adjustments to the Bazel plumbing:

* Bazel resolves the module graph in the build phase too, which is
  sandboxed and has no network, so pin a checkout of the Bazel Central
  Registry and point `--registry` at it rather than letting Bazel reach
  out to https://bcr.bazel.build. Same approach as the livegrep package,
  and the same registry revision so the two share a store path.

* bzlmod namespaces the host-inspecting config repositories by the module
  extension that generates them, so buildBazelPackage's unprefixed
  `local_*` globs no longer match them and the old `host_platform`
  cleanup no longer finds its target. Two of them have to go:
  `local_config_shell` (new in the 4.x dependency graph, via rules_shell)
  embeds the absolute path of the build shell and trips the fetch
  derivation's allowedRequisites, and `local_config_cc_toolchains`
  registers `@local_config_cc//:cc-compiler-k8`, which would pin the
  deps tarball to the CPU it was generated on and break the single hash
  on every other platform. Bazel regenerates both offline during the
  build phase.

* `removeLocalConfigCC = false` was a no-op: buildBazelPackage spells the
  argument `removeLocalConfigCc`, so the misspelled one fell through to
  mkDerivation and `local_config_cc` was being removed regardless. Drop
  the dead line; the cleanup above now states the intent explicitly.

The clang `--cxxopt=-x c++` flags, `removeRulesCC` and the bazel_7 pin
all still apply unchanged.

Verified on x86_64-linux and aarch64-linux: the deps tarball reproduces
the same hash when built natively on either, `protoc-gen-js --version`
reports 4.0.2 (the flag is new in 4.0.1), and the plugin generates JS for
a proto3 file exercising enums, bytes, repeated fields, nested messages
and maps. The generated code round-trips through serializeBinary /
deserializeBinary against the matching google-protobuf 4.0.2 runtime,
including the utf8 validation that 4.0.0 made the default.

meta.maintainers: this package had none; adding byteflavour, who did
this bump.

Assisted-by: Claude Code (Anthropic); primary model Claude Opus 5,
orchestrated by Claude Sonnet 5
---
 pkgs/by-name/pr/protoc-gen-js/package.nix | 42 +++++++++++++++++++----
 1 file changed, 36 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-js/package.nix b/pkgs/by-name/pr/protoc-gen-js/package.nix
index 5d16360767f7..063891d6c97f 100644
--- a/pkgs/by-name/pr/protoc-gen-js/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-js/package.nix
@@ -17,19 +17,35 @@ let
       }
     else
       buildBazelPackage;
+
+  # Since 4.0.0 the project resolves its dependencies with bzlmod instead of a
+  # WORKSPACE file. Bazel needs the registry to compute the main repo mapping in
+  # the (sandboxed, network-less) build phase as well, so pin a checkout of the
+  # Bazel Central Registry instead of letting Bazel reach out to
+  # https://bcr.bazel.build.
+  registry = fetchFromGitHub {
+    owner = "bazelbuild";
+    repo = "bazel-central-registry";
+    rev = "0f256a72067e42d62bb568cc2619f98deed139e2";
+    hash = "sha256-OcMLg0KiAQOJZLH8r+QkeQ9bxcEc4L0dCgyUv5PkLQk=";
+  };
 in
 buildBazelPackage' rec {
   pname = "protoc-gen-js";
-  version = "3.21.4";
+  version = "4.0.2";
 
   src = fetchFromGitHub {
     owner = "protocolbuffers";
     repo = "protobuf-javascript";
     rev = "v${version}";
-    hash = "sha256-eIOtVRnHv2oz4xuVc4aL6JmhpvlODQjXHt1eJHsjnLg=";
+    hash = "sha256-vFTR7dwquZht4st90bFQ9CJMYBPbL+DWO0uQ3xsXIBU=";
   };
 
   bazel = bazel_7;
+  bazelFlags = [
+    "--registry"
+    "file://${registry}"
+  ];
   bazelTargets = [ "generator:protoc-gen-js" ];
   bazelBuildFlags = lib.optionals stdenv.cc.isClang [
     "--cxxopt=-x"
@@ -38,7 +54,6 @@ buildBazelPackage' rec {
     "--host_cxxopt=c++"
   ];
   removeRulesCC = false;
-  removeLocalConfigCC = false;
 
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
     LIBTOOL = "${cctools}/bin/libtool";
@@ -46,10 +61,25 @@ buildBazelPackage' rec {
 
   fetchAttrs = {
     preInstall = ''
-      rm -rv "$bazelOut/external/host_platform"
+      # Bazel generates these repositories by inspecting the build host, so they
+      # must not be captured in the fixed-output deps tarball: they leak store
+      # paths into it (which trips allowedRequisites) and they pin the host CPU,
+      # which would make the single hash below wrong on every platform but the
+      # one it was generated on. Bazel regenerates all of them offline during the
+      # build phase.
+      #
+      # buildBazelPackage already drops the unprefixed `local_*` repositories,
+      # but since 4.0.0 the project builds with bzlmod, which namespaces them by
+      # the module extension that creates them (`~` separator on Bazel 7, `+` on
+      # Bazel 8+) so the plain globs no longer match. The ones that matter here:
+      #
+      #   *~local_config_cc_toolchains    registers @local_config_cc//:cc-compiler-k8
+      #   *~local_config_shell            embeds the absolute path of the build shell
+      #   *~host_platform                 (already handled before the bzlmod switch)
+      rm -rf "$bazelOut"/external/*[~+]{host_platform,local_config_*}
     '';
 
-    hash = "sha256-znkwUs984vbinz/BLo1uxQ+PvxkpXo719lJu4TD1Vmg=";
+    hash = "sha256-bc+VwWhHzXIblFGYf8gfRTZvAiBY4L9L9texuJlxRYI=";
   };
 
   buildAttrs.installPhase = ''
@@ -67,6 +97,6 @@ buildBazelPackage' rec {
       bsd3
     ];
     sourceProvenance = [ lib.sourceTypes.fromSource ];
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.byteflavour ];
   };
 }
