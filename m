From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] espeak-ng: backport TextToPhonemesWithTerminator support
Date: Wed, 03 Sep 2025 03:25:08 +0000
Message-ID: <439761.patch.bc541d82752f@nixpkgs.nixlore.dev>
In-Reply-To: <439761@nixpkgs.nixlore.dev>
References: <439761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439761/commits/bc541d82752ff8435207b1fa853b1bccd34a3570
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for piper 1.3.0. There is no breaking API change.
---
 pkgs/applications/audio/espeak-ng/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
index 2025c8ce5ced..ae5fb257cbbc 100644
--- a/pkgs/applications/audio/espeak-ng/default.nix
+++ b/pkgs/applications/audio/espeak-ng/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   replaceVars,
 
   # build system
@@ -70,6 +71,11 @@ stdenv.mkDerivation rec {
   patches = [
     # https://github.com/espeak-ng/espeak-ng/pull/2274
     ./libsonic.patch
+    (fetchpatch {
+      name = "espeak-ng-text-to-phonemes-with-terminator.patch";
+      url = "https://github.com/espeak-ng/espeak-ng/commit/2108b1e8ae02f49cc909894a1024efdfde6682fd.patch";
+      hash = "sha256-XjEc1r7F88xZOfeUey0R6Xv6vu4Wy8GtWxXFG2NTf9g=";
+    })
   ]
   ++ lib.optionals mbrolaSupport [
     # Hardcode correct mbrola paths.
