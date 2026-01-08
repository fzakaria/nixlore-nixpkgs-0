From: "ThwyIgo" <thiagopachecorocha@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ulfius: fix dependencies propagation
Date: Thu, 08 Jan 2026 16:34:13 +0000
Message-ID: <478129.patch.683c8abee8d7@nixpkgs.nixlore.dev>
In-Reply-To: <478129@nixpkgs.nixlore.dev>
References: <478129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478129/commits/683c8abee8d75d7c36bc67aa0e1000ca68fb8ad6
X-GitHub-Login: ThwyIgo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some dependencies need to be visible to some build tools when this
package is installed (e.g.: CMake).
---
 pkgs/by-name/ul/ulfius/package.nix | 37 +++++++++++++++++++++++-------
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ul/ulfius/package.nix b/pkgs/by-name/ul/ulfius/package.nix
index 7b44f35fcdbe..21542df0d6ad 100644
--- a/pkgs/by-name/ul/ulfius/package.nix
+++ b/pkgs/by-name/ul/ulfius/package.nix
@@ -2,7 +2,18 @@
   lib,
   stdenv,
   fetchFromGitHub,
+
+  withJson ? true,
+  withHttps ? true,
+  withWebsockets ? true,
+  withCurl ? true,
+  withLogger ? true,
+  withUwsc ? withWebsockets, # uwsc depends on websockets
+
+  # nativeBuildInputs
   cmake,
+
+  # Optional dependencies
   curl,
   gnutls,
   jansson,
@@ -29,14 +40,24 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
-  buildInputs = [
-    curl
-    gnutls
-    jansson
+  propagatedBuildInputs = [
     libmicrohttpd
     orcania
-    yder
-    zlib
+  ]
+  ++ lib.optionals withJson [ jansson ]
+  ++ lib.optionals withCurl [ curl ]
+  ++ lib.optionals (withHttps || withWebsockets) [ gnutls ]
+  ++ lib.optionals withLogger [ yder ]
+  ++ lib.optionals withWebsockets [ zlib ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "WITH_CURL" withCurl)
+    (lib.cmakeBool "WITH_JANSSON" withJson)
+    (lib.cmakeBool "WITH_GNUTLS" (withHttps || withWebsockets))
+    (lib.cmakeBool "WITH_YDER" withLogger)
+    (lib.cmakeBool "BUILD_UWSC" (withUwsc && withWebsockets))
+    (lib.cmakeBool "WITH_WEBSOCKET" withWebsockets)
+    (lib.cmakeBool "WITH_WEBSOCKET_MESSAGE_LIST" withWebsockets)
   ];
 
   meta = {
@@ -45,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/babelouest/ulfius/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.lgpl21Only;
     maintainers = with lib.maintainers; [ drupol ];
-    mainProgram = "uwsc";
     platforms = lib.platforms.all;
-  };
+  }
+  // lib.optionalAttrs (withUwsc && withWebsockets) { mainProgram = "uwsc"; };
 })
