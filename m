From: "larry" <26318510+larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-server: fix darwin build, add aarch64-darwin
Date: Sat, 03 Oct 2026 00:07:07 +0000
Message-ID: <569624.patch.bcdff2b5e48c@nixpkgs.nixlore.dev>
In-Reply-To: <569624@nixpkgs.nixlore.dev>
References: <569624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569624/commits/bcdff2b5e48cf6bea13bebd5743743e6eba0aa53
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin-only build step copied a prebuilt @parcel/watcher binary
from prebuilds/darwin-x64/. @parcel/watcher 2.x no longer ships that
folder, and VS Code's postinstall removes the per-platform prebuilt
packages. Build the module from source with node-gyp instead, as
upstream's macOS release job does via npm_config_build_from_source.

The kerberos native module needs the GSS-API headers, but the nixpkgs
Apple SDK has no usr/include/gssapi. Use libkrb5 on all platforms, as
openvscode-server already does.

aarch64-darwin was never in meta.platforms, and the treewide removal
of x86_64-darwin left the package Linux-only, although upstream builds
and ships macOS releases.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/co/code-server/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/code-server/package.nix b/pkgs/by-name/co/code-server/package.nix
index 287ee31dde0f..c0e8a9233a33 100644
--- a/pkgs/by-name/co/code-server/package.nix
+++ b/pkgs/by-name/co/code-server/package.nix
@@ -152,10 +152,10 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxkbfile
+    libkrb5
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libsecret
-    libkrb5
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     cctools
@@ -289,11 +289,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Use prebuilt binary for @parcel/watcher, which requires macOS SDK 10.13+
-    # (see issue #101229).
+    # VS Code's postinstall removes the prebuilt @parcel/watcher binary, so
+    # build it from source, as upstream's macOS release build does.
     pushd ./lib/vscode/remote/node_modules/@parcel/watcher
-    mkdir -p ./build/Release
-    mv ./prebuilds/darwin-x64/node.napi.glibc.node ./build/Release/watcher.node
+    node "$npm_config_node_gyp" rebuild
     jq "del(.scripts) | .gypfile = false" ./package.json | sponge ./package.json
     popd
   ''
@@ -372,6 +371,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
+      "aarch64-darwin"
     ];
     mainProgram = "code-server";
   };
