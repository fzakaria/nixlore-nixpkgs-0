From: "Mirko Lenz" <mirko@mirkolenz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] llama-cpp: fetch the release tarball instead of a git clone
Date: Mon, 31 Aug 2026 08:54:19 +0000
Message-ID: <558301.patch.a8349ee1611e@nixpkgs.nixlore.dev>
In-Reply-To: <558301@nixpkgs.nixlore.dev>
References: <558301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558301/commits/a8349ee1611ebbd9d8be88072d1c197f310eb5dc
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/ll/llama-cpp/package.nix | 12 +++++-------
 pkgs/by-name/ll/llama-cpp/update.sh   |  4 +++-
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index c8b822ce43a5..c57b0c127ead 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -45,7 +45,10 @@
 }:
 
 let
+  # Upstream reads these from git, which the release tarball does not ship.
+  # They are purely informational: `llama-server --version`, `/props`, and the web UI.
   buildNumber = "10566";
+  buildCommit = "bb4caa7";
 
   # It's necessary to consistently use backendStdenv when building with CUDA support,
   # otherwise we get libstdc++ errors downstream.
@@ -95,12 +98,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "ggml-org";
     repo = "llama.cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6cK5BMCCEUWL+590+WbrRInH3eEnsZ/S5m71IIBgDsA=";
-    leaveDotGit = true;
-    postFetch = ''
-      git -C "$out" rev-parse --short HEAD > $out/COMMIT
-      find "$out" -name .git -print0 | xargs -0 rm -rf
-    '';
+    hash = "sha256-46b+5YWwF5k1vBBzsjSCrn6k8dkPuBYy2bqWhgFqCbQ=";
   };
 
   patches = [ ];
@@ -142,7 +140,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   };
 
   preConfigure = ''
-    prependToVar cmakeFlags "-DLLAMA_BUILD_COMMIT:STRING=$(cat COMMIT)"
     pushd ${finalAttrs.npmRoot}
     LLAMA_BUILD_NUMBER=${buildNumber} npm run build
     popd
@@ -164,6 +161,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (cmakeBool "GGML_RPC" rpcSupport)
     (cmakeBool "GGML_VULKAN" vulkanSupport)
     (cmakeFeature "LLAMA_BUILD_NUMBER" buildNumber)
+    (cmakeFeature "LLAMA_BUILD_COMMIT" buildCommit)
   ]
   ++ optionals cpuArchDynamicDispatch [
     # Build all CPU backend variants for runtime dynamic dispatch.
diff --git a/pkgs/by-name/ll/llama-cpp/update.sh b/pkgs/by-name/ll/llama-cpp/update.sh
index 7a03d8294712..1acccf6adbb7 100755
--- a/pkgs/by-name/ll/llama-cpp/update.sh
+++ b/pkgs/by-name/ll/llama-cpp/update.sh
@@ -28,10 +28,12 @@ version="$(github "$api/releases/latest" | jq -er '.tag_name | ltrimstr("v") | s
   exit 1
 }
 
-# llama.cpp reads the build number from git, which the release tarball does not ship.
+# llama.cpp reads the build number and commit from git, which the release tarball does not ship.
 # Every release carries the matching nightly tag as an asset.
 build_number="$(github "https://github.com/$repo/releases/download/v$version/nightly-tag.txt")"
+build_commit="$(github -H "Accept: application/vnd.github.sha" "$api/commits/v$version")"
 
 cd "$(git rev-parse --show-toplevel)"
 nix-update "${UPDATE_NIX_ATTR_PATH:-llama-cpp}" --version "$version"
 set_attr buildNumber "${build_number#b}"
+set_attr buildCommit "${build_commit:0:7}"
