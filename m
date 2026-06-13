From: "Ian Mitchell" <mitchell.ian.2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] supercolliderPlugins: fix FFTW3F-INCLUDE-DIR build error
Date: Sat, 13 Jun 2026 22:23:17 +0000
Message-ID: <531489.patch.cfa8792facbc@nixpkgs.nixlore.dev>
In-Reply-To: <531489@nixpkgs.nixlore.dev>
References: <531489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531489/commits/cfa8792facbc716f48aaac385a242a4fa878236f
X-GitHub-Login: pretentiousUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sc3-plugins requires the `fftw3F` (or `fftw3Float`) package, due to its
UGens utilizing the library. Without including `fftw3Float` in the
`buildInput` variable, sc3-plugins will not compile.
---
 .../interpreters/supercollider/plugins/sc3-plugins.nix          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
index a3203e87bc06..f13f8feb1c17 100644
--- a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
+++ b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
@@ -6,6 +6,7 @@
   cmake,
   supercollider,
   fftw,
+  fftwFloat,
   gitUpdater,
 }:
 
@@ -25,6 +26,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     supercollider
     fftw
+    fftwFloat # builds without this will return an error message about no FFTW3F-INCLUDE-DIR
   ];
 
   cmakeFlags = [
