From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/27] bunny: fix Bun vendoring across platforms
Date: Tue, 17 Nov 2026 13:04:06 +0000
Message-ID: <589506.patch.34b28b3e30ef@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506/commits/34b28b3e30ef87d9e1cf67bd1d94664c157a6875
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install dependencies for every CPU, operating system and libc so the
vendored dependency tree is independent of the build platform.

Skip lifecycle scripts and remove the optional cpu-features addon. An
unbuilt addon breaks Bun compilation; ssh2 supports falling back without it.

Assisted-By: pi (gpt-6.1-sol)
---
 pkgs/by-name/bu/bunny/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bu/bunny/package.nix b/pkgs/by-name/bu/bunny/package.nix
index 6c51f0de7ee3..0923413d6e4b 100644
--- a/pkgs/by-name/bu/bunny/package.nix
+++ b/pkgs/by-name/bu/bunny/package.nix
@@ -38,7 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
     buildPhase = ''
       runHook preBuild
       export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
-      bun install --no-progress --frozen-lockfile --no-cache
+      bun install --cpu="*" --os="*" --libc="*" --ignore-scripts --no-progress --frozen-lockfile --no-cache
+
+      # Optional host-built ssh2 optimization; use its pure-JS fallback.
+      rm -rf node_modules/cpu-features
 
       runHook postBuild
     '';
@@ -52,14 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postInstall
     '';
 
-    outputHash =
-      {
-        x86_64-linux = "sha256-KvLlAVwL1tvt0vsW7QIaZKDmUkw3ejbo3zN9qmT6ou8=";
-        aarch64-linux = "sha256-ojB0CwU1vyuewNXeC+g9y8O90EjeAFfnbfhRcSskSsE=";
-        aarch64-darwin = "sha256-p8zVVP2AFpCU0xzxEzixCsKPDddMaqTeoW0yTG2iWw8=";
-      }
-      .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
-
+    outputHash = "sha256-nLrbb5oS1G0RGVNXhFuavdJcC0UYUIxYtWfjr7wUGh4=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
