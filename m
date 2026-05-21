From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dr14_tmeter: migrate to pyproject
Date: Thu, 21 May 2026 22:36:46 +0000
Message-ID: <522820.patch.4944d89f96ce@nixpkgs.nixlore.dev>
In-Reply-To: <522820@nixpkgs.nixlore.dev>
References: <522820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522820/commits/4944d89f96ce656473e25082152a135d6d15f8c4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dr14_tmeter/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/dr14_tmeter/package.nix b/pkgs/by-name/dr/dr14_tmeter/package.nix
index 921b920cc613..34f57c0b7deb 100644
--- a/pkgs/by-name/dr/dr14_tmeter/package.nix
+++ b/pkgs/by-name/dr/dr14_tmeter/package.nix
@@ -2,13 +2,17 @@
   lib,
   fetchFromGitHub,
   python3Packages,
-  pkgs,
+  flac,
+  vorbis-tools,
+  ffmpeg,
+  faad2,
+  lame,
 }:
 
 python3Packages.buildPythonApplication {
   pname = "dr14_tmeter";
   version = "1.0.16-unstable-2025-09-27";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hboetes";
@@ -17,7 +21,9 @@ python3Packages.buildPythonApplication {
     sha256 = "sha256-3z9Gi32aG6Tk9UHpfT1VqmBZpFJrlKB+NZFu3CH+18U=";
   };
 
-  propagatedBuildInputs = with pkgs; [
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = [
     python3Packages.numpy
     python3Packages.mutagen
     flac
