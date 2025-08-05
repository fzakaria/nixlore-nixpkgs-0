From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-editing-services: enable/disable tests in Meson
Date: Tue, 05 Aug 2025 12:55:53 +0000
Message-ID: <431159.patch.de3b71ba40b0@nixpkgs.nixlore.dev>
In-Reply-To: <431159@nixpkgs.nixlore.dev>
References: <431159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431159/commits/de3b71ba40b0af0762f3cb96c1ad18c9db86bc77
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures that tests are disabled when cross-compiling.
This is necessary as tests/validate requires `gst-tester-1.0` to be executable.
---
 pkgs/development/libraries/gstreamer/ges/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/gstreamer/ges/default.nix b/pkgs/development/libraries/gstreamer/ges/default.nix
index 2e2a9fdae3fa..a03b18bb059f 100644
--- a/pkgs/development/libraries/gstreamer/ges/default.nix
+++ b/pkgs/development/libraries/gstreamer/ges/default.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [
     (lib.mesonEnable "doc" enableDocumentation)
+    (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
   ];
 
   postPatch = ''
