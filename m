From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchaudio.gpuCheck: fix tests
Date: Tue, 13 Oct 2026 00:59:50 +0000
Message-ID: <573428.patch.757e651a2a60@nixpkgs.nixlore.dev>
In-Reply-To: <573428@nixpkgs.nixlore.dev>
References: <573428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573428/commits/757e651a2a606c5770d8b5ad4cca64503de5ebf8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the /homeless-shelter permission denied error

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/torchaudio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index d32064e0da90..1b359120e6b5 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -23,6 +23,7 @@
   sentencepiece,
   soundfile,
   unidecode,
+  writableTmpDirAsHomeHook,
 
   # passthru
   torchaudio,
@@ -112,6 +113,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     librosa
     requests
     soundfile
+    writableTmpDirAsHomeHook
   ];
 
   disabledTestPaths = [
