From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/39] asahi-fwextract: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:50:00 +0000
Message-ID: <518115.patch.724d76b220b4@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/724d76b220b46873f86124e8c856be2024608bdb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asahi-fwextract/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asahi-fwextract/package.nix b/pkgs/by-name/as/asahi-fwextract/package.nix
index f16b809eaf63..3c4c27fff6b2 100644
--- a/pkgs/by-name/as/asahi-fwextract/package.nix
+++ b/pkgs/by-name/as/asahi-fwextract/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   gzip,
   gnutar,
@@ -8,7 +8,7 @@
   nix-update-script,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "asahi-fwextract";
   version = "0.8.0";
   pyproject = true;
@@ -28,7 +28,7 @@ python3.pkgs.buildPythonApplication rec {
       --replace-fail '"xf"' '"-x", "-I", "${gzip}/bin/gzip", "-f"'
   '';
 
-  build-system = [ python3.pkgs.setuptools ];
+  build-system = [ python3Packages.setuptools ];
 
   passthru = {
     updateScript = nix-update-script { };
