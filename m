From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-rs: Include nasm only when targeting x86 arch
Date: Sun, 29 Nov 2026 19:54:39 +0000
Message-ID: <595194.patch.1d68891abd0b@nixpkgs.nixlore.dev>
In-Reply-To: <595194@nixpkgs.nixlore.dev>
References: <595194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595194/commits/1d68891abd0b123a9359d90aabd0d2ce249de736
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NASM is an x86-targeting assembler.
---
 pkgs/development/libraries/gstreamer/rs/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
index 9beb6afa85d0..d160a4489d8d 100644
--- a/pkgs/development/libraries/gstreamer/rs/default.nix
+++ b/pkgs/development/libraries/gstreamer/rs/default.nix
@@ -262,13 +262,15 @@ stdenv.mkDerivation (finalAttrs: {
     cargo
     cargo-c
     jq
-    nasm
     validatePkgConfig
   ]
   ++ lib.optionals requiresBindgen [
     cmake
     rustPlatform.bindgenHook
   ]
+  ++ lib.optionals stdenv.hostPlatform.isx86 [
+    nasm
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     lld
   ]
