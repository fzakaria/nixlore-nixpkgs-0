From: "Marcel Sackermann" <marcel@m0gg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: remove obsolete rpcServer workaround
Date: Sat, 15 Aug 2026 18:40:00 +0000
Message-ID: <553057.patch.e31fbd08399b@nixpkgs.nixlore.dev>
In-Reply-To: <553057@nixpkgs.nixlore.dev>
References: <553057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553057/commits/e31fbd08399b4e6530e1b3259127ea7152fa669c
X-GitHub-Login: m0gg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now installs ggml-rpc-server via CMake's install() target
(tools/rpc/CMakeLists.txt: install(TARGETS ${TARGET} RUNTIME) guarded
by LLAMA_TOOLS_INSTALL, which is ON by default in standalone mode).

Remove the now-obsolete CMAKE_SKIP_BUILD_RPATH flag and the manual
cp of the binary from postInstall.

Assisted-by: pi (Ornith-1.0-35B)
---
 pkgs/by-name/ll/llama-cpp/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 043814b728d1..9c2052226593 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -179,11 +179,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ++ optionals metalSupport [
     (cmakeFeature "CMAKE_C_FLAGS" "-D__ARM_FEATURE_DOTPROD=1")
     (cmakeBool "LLAMA_METAL_EMBED_LIBRARY" true)
-  ]
-  ++ optionals rpcSupport [
-    # This is done so we can move rpc-server out of bin because llama.cpp doesn't
-    # install rpc-server in their install target.
-    (cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
   ];
 
   # upstream plans on adding targets at the cmakelevel, remove those
@@ -195,8 +190,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd llama-server --bash <($out/bin/llama-server --completion-bash)
-  ''
-  + optionalString rpcSupport "cp bin/rpc-server $out/bin/llama-rpc-server";
+  '';
 
   # the tests are failing as of 2025-08
   doCheck = false;
