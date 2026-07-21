From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kaldi: add online2-cli-nnet3-decode-faster cli
Date: Tue, 21 Jul 2026 15:14:46 +0000
Message-ID: <544252.patch.4206f60585a4@nixpkgs.nixlore.dev>
In-Reply-To: <544252@nixpkgs.nixlore.dev>
References: <544252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544252/commits/4206f60585a4e5027a1e7c58f8e8a680c918e527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaldi/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/ka/kaldi/package.nix b/pkgs/by-name/ka/kaldi/package.nix
index f9684beb108f..ddc848a2b026 100644
--- a/pkgs/by-name/ka/kaldi/package.nix
+++ b/pkgs/by-name/ka/kaldi/package.nix
@@ -8,6 +8,7 @@
   cmake,
   pkg-config,
   fetchFromGitHub,
+  fetchurl,
   python3,
   _experimental-update-script-combinators,
   common-updater-scripts,
@@ -28,6 +29,18 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-ZnVSQTETrMeU+pkqy50ldAe8g1pbnG7VS1utcUy28ls=";
   };
 
+  postPatch = ''
+    cp ${
+      fetchurl {
+        url = "https://raw.githubusercontent.com/rhasspy/rhasspy-speech/8a7bcc977d9c12fed89ab990089ed64524e54d2a/kaldi/src/online2bin/online2-cli-nnet3-decode-faster.cc";
+        hash = "sha256-eKItaomBw3xE9unVuMSmzUwJfnpfLExxusKW+bhvaJI=";
+      }
+    } src/online2bin/online2-cli-nnet3-decode-faster.cc
+
+    substituteInPlace src/online2bin/Makefile \
+      --replace-fail "ivector-randomize" "ivector-randomize online2-cli-nnet3-decode-faster"
+  '';
+
   cmakeFlags = [
     "-DKALDI_BUILD_TEST=off"
     "-DBUILD_SHARED_LIBS=on"
