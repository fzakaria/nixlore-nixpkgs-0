From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchaudio: remove broken fairseq from dependencies
Date: Sat, 04 Jul 2026 11:51:40 +0000
Message-ID: <538349.patch.b3c3a965fd41@nixpkgs.nixlore.dev>
In-Reply-To: <538349@nixpkgs.nixlore.dev>
References: <538349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538349/commits/b3c3a965fd41c37c5b243b862502e83eebecb2e7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchaudio/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index a727d78159fe..a4c634349f47 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -23,8 +23,6 @@
   sentencepiece,
   soundfile,
   unidecode,
-  # linux-only:
-  fairseq,
 
   # passthru
   torchaudio,
@@ -114,9 +112,6 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     librosa
     requests
     soundfile
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    fairseq
   ];
 
   disabledTestPaths = [
