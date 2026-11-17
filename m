From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/27] mystmd: fix Bun vendoring across platforms
Date: Tue, 17 Nov 2026 13:04:22 +0000
Message-ID: <589506.patch.648a43351721@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506/commits/648a433517219eb3efaf8353c4b3efcf0f78e655
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install dependencies for every CPU, operating system and libc so the
vendored dependency tree is independent of the build platform.

Disable the native dependency linker while vendoring so esbuild retains
its platform-selecting JavaScript launchers instead of links to foreign
binaries. Keep host-specific tool selection outside the shared vendor tree.

Assisted-By: pi (gpt-6.1-sol)
---
 pkgs/by-name/my/mystmd/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/my/mystmd/package.nix b/pkgs/by-name/my/mystmd/package.nix
index a0b91fd214ee..0b033d36ed44 100644
--- a/pkgs/by-name/my/mystmd/package.nix
+++ b/pkgs/by-name/my/mystmd/package.nix
@@ -41,8 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
     buildPhase = ''
       runHook preBuild
       export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+      # Keep platform-selecting launchers when installing every platform.
+      export BUN_FEATURE_FLAG_DISABLE_NATIVE_DEPENDENCY_LINKER=1
       # only the root node_modules is copied out; upstream defaults to isolated
-      bun install --no-progress --frozen-lockfile --no-cache --linker=hoisted
+      bun install --cpu="*" --os="*" --libc="*" --no-progress --frozen-lockfile --no-cache --linker=hoisted
 
       runHook postBuild
     '';
@@ -56,14 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postInstall
     '';
 
-    outputHash =
-      {
-        x86_64-linux = "sha256-mUJZDaFKPTci/Wq3lnXrh3tzfjpsybW/EyRVmftV0HE=";
-        aarch64-linux = "sha256-W/wTX4Yp4a+qnlZfb3Z7UnuXa2BgjcNp/WmI6TSiY5c=";
-        aarch64-darwin = "sha256-RqBSDEnA4M6KFfQXIv6QnrW+TFcEMW00AWQ9XgdnkCc=";
-      }
-      .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
-
+    outputHash = "sha256-VlJ8p0Haas8mu76bcT4Y0ZZlaHfkZolb67mAkzM7MH8=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
