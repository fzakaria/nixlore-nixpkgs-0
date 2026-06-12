From: "hexzii" <hexzii@nichijou.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sox_ng: 14.7.1.2 -> 14.8.0.1
Date: Fri, 12 Jun 2026 04:01:47 +0000
Message-ID: <530922.patch.a3d0fd582448@nixpkgs.nixlore.dev>
In-Reply-To: <530922@nixpkgs.nixlore.dev>
References: <530922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530922/commits/a3d0fd582448f4f83fad9444fe70300a59464be7
X-GitHub-Login: hexadecimal233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sox_ng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/sox_ng/package.nix b/pkgs/by-name/so/sox_ng/package.nix
index a94ec98e06c9..3b557df01d9c 100644
--- a/pkgs/by-name/so/sox_ng/package.nix
+++ b/pkgs/by-name/so/sox_ng/package.nix
@@ -48,13 +48,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sox";
-  version = "14.7.1.2";
+  version = "14.8.0.1";
 
   src = fetchFromCodeberg {
     owner = "sox_ng";
     repo = "sox_ng";
     tag = "sox_ng-${finalAttrs.version}";
-    hash = "sha256-yIebX0a/fbpr/NMgiK+gjDPNValf3gITpxDSJAc6eAw=";
+    hash = "sha256-dHyDbMYvydC7ayG0n+RXK59w1vMTsi6y9jsYHBppC9k=";
   };
 
   strictDeps = true;
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional enableAMR opencore-amr
     ++ lib.optional enableFLAC flac
     ++ lib.optional enableFFTW fftw
-    ++ lib.optional enableLadspa ladspa-sdk
+    ++ lib.optional (enableLadspa && stdenv.hostPlatform.isLinux) ladspa-sdk
     ++ lib.optional enableLame lame
     ++ lib.optional enableLibao libao
     ++ lib.optional enableLibid3tag libid3tag
