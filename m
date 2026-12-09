From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumble: override speexdsp to disable fftw in build
Date: Wed, 09 Dec 2026 16:05:37 +0000
Message-ID: <599898.patch.c24ae160ad0b@nixpkgs.nixlore.dev>
In-Reply-To: <599898@nixpkgs.nixlore.dev>
References: <599898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599898/commits/c24ae160ad0bbe6a40bae23c7ccb248969aa1b7f
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/applications/networking/mumble/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index e729c9940496..8ccf7b0d5174 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -40,6 +40,8 @@
 }:
 
 let
+  speexdsp' = speexdsp.override { withFftw3 = false; };
+
   generic =
     overrides: source:
     (overrides.stdenv or stdenv).mkDerivation (
@@ -118,7 +120,7 @@ let
         libopus
         libsndfile
         libvorbis
-        speexdsp
+        speexdsp'
         qt5.qtsvg
         rnnoise
       ]
