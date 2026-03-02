From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] octavePackages.audio: 2.0.5 -> 2.0.10 (Broken)
Date: Mon, 02 Mar 2026 21:57:10 +0000
Message-ID: <495985.patch.a0b51629f9e6@nixpkgs.nixlore.dev>
In-Reply-To: <495985@nixpkgs.nixlore.dev>
References: <495985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495985/commits/a0b51629f9e6a43a0312299f11dd9597dd936484
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Audio package build.
However, it cannot be built into an Octave env.

The nixpkgs issue is
https://github.com/NixOS/nixpkgs/pull/495985
---
 .../development/octave-modules/audio/default.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/octave-modules/audio/default.nix b/pkgs/development/octave-modules/audio/default.nix
index b7d3e2145162..777cf5d40249 100644
--- a/pkgs/development/octave-modules/audio/default.nix
+++ b/pkgs/development/octave-modules/audio/default.nix
@@ -1,7 +1,8 @@
 {
   buildOctavePackage,
   lib,
-  fetchurl,
+  fetchFromGitHub,
+  nix-update-script,
   jack2,
   alsa-lib,
   rtmidi,
@@ -10,11 +11,13 @@
 
 buildOctavePackage rec {
   pname = "audio";
-  version = "2.0.5";
+  version = "2.0.10";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-/4akeeOQnvTlk9ah+e8RJfwJG2Eq2HAGOCejhiIUjF4=";
+  src = fetchFromGitHub {
+    owner = "gnu-octave";
+    repo = "octave-audio";
+    tag = "release-${version}";
+    sha256 = "sha256-v7FKj9GSlX86zpOcw1xKxy150ivUxpjU/rvg+3OGs2s=";
   };
 
   nativeBuildInputs = [
@@ -27,11 +30,14 @@ buildOctavePackage rec {
     rtmidi
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=release-(.*)" ]; };
+
   meta = {
     homepage = "https://gnu-octave.github.io/packages/audio/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ KarlJoad ];
     description = "Audio and MIDI Toolbox for GNU Octave";
     platforms = lib.platforms.linux; # Because of run-time dependency on jack2 and alsa-lib
+    broken = true;
   };
 }
