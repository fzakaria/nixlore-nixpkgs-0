From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwebsockets: Fix CMake config for static build
Date: Wed, 08 Apr 2026 08:38:12 +0000
Message-ID: <507822.patch.45b7befa6e57@nixpkgs.nixlore.dev>
In-Reply-To: <507822@nixpkgs.nixlore.dev>
References: <507822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507822/commits/45b7befa6e5722d74f11573968d4d2f325da27f7
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwebsockets/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libwebsockets/package.nix b/pkgs/by-name/li/libwebsockets/package.nix
index 973541089c39..1435543f0ad7 100644
--- a/pkgs/by-name/li/libwebsockets/package.nix
+++ b/pkgs/by-name/li/libwebsockets/package.nix
@@ -69,6 +69,13 @@ stdenv.mkDerivation (finalAttrs: {
       ]
   );
 
+  # Remove after https://github.com/warmcat/libwebsockets/pull/3567 has been merged or otherwise addressed
+  postPatch = lib.optionalString stdenv.hostPlatform.isStatic ''
+    substituteInPlace "cmake/libwebsockets-config.cmake.in" --replace-fail \
+      "set(LIBWEBSOCKETS_LIBRARIES websockets websockets_shared)" \
+      "set(LIBWEBSOCKETS_LIBRARIES websockets)"
+  '';
+
   postInstall = ''
     # Fix path that will be incorrect on move to "dev" output.
     substituteInPlace "$out/lib/cmake/libwebsockets/LibwebsocketsTargets-release.cmake" \
