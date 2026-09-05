From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst-plugins-good: fix build on musl
Date: Sat, 05 Sep 2026 23:48:18 +0000
Message-ID: <560357.patch.46ff1d45c845@nixpkgs.nixlore.dev>
In-Reply-To: <560357@nixpkgs.nixlore.dev>
References: <560357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560357/commits/46ff1d45c8451dd4df6fdcd0c356357cb26135d3
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/good/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 00b47201a47e..05b8833cbba5 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -258,9 +258,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     NIX_LDFLAGS =
-      # linking error on Darwin
+      # linking error on Darwin and musl systems
       # https://github.com/NixOS/nixpkgs/pull/70690#issuecomment-553694896
-      lib.optionalString stdenv.hostPlatform.isDarwin "-lncurses";
+      lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isMusl) "-lncurses";
   };
 
   # fails 1 tests with "Unexpected critical/warning: g_object_set_is_valid_property: object class 'GstRtpStorage' has no property named ''"
