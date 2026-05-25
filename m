From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asio: 1.36.0 -> 1.38.0
Date: Mon, 25 May 2026 03:59:17 +0000
Message-ID: <523871.patch.a38ae4f554f1@nixpkgs.nixlore.dev>
In-Reply-To: <523871@nixpkgs.nixlore.dev>
References: <523871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523871/commits/a38ae4f554f1254f0376640e3c9425752131abce
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chriskohlhoff/asio/compare/asio-1-36-0...asio-1-38-0
---
 pkgs/by-name/as/asio/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/asio/package.nix b/pkgs/by-name/as/asio/package.nix
index 952ae79565ef..0758f5ea9342 100644
--- a/pkgs/by-name/as/asio/package.nix
+++ b/pkgs/by-name/as/asio/package.nix
@@ -7,7 +7,7 @@
   openssl,
   boost,
   testers,
-  asioVersion ? "1.36.0",
+  asioVersion ? "1.38.0",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,11 +23,13 @@ stdenv.mkDerivation (finalAttrs: {
         # Preserve 1.32.0 because some project depends on asio/io_service.hpp
         "1.32.0" = "sha256-PBoa4OAOOmHas9wCutjz80rWXc3zGONntb9vTQk3FNY=";
         "1.36.0" = "sha256-BhJpE5+t0WXsuQ5CtncU0P8Kf483uFoV+OGlFLc7TpQ=";
+        "1.38.0" = "sha256-pkSu8XMibmRPMoS3v5hO34oJb077bYc9KWELj3t8D6M=";
       }
       .${asioVersion} or (throw "Unsupported asio version. Please use overrideAttrs directly");
   };
 
-  sourceRoot = "${finalAttrs.src.name}/asio";
+  sourceRoot =
+    finalAttrs.src.name + lib.optionalString (lib.versionOlder finalAttrs.version "1.38.0") "/asio";
 
   patches = [
     # Linking against `boost_system` fails because the stub compiled library
