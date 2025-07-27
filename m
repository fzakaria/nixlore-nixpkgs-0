From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: convert to pyproject = true
Date: Sun, 27 Jul 2025 19:08:45 +0000
Message-ID: <428911.patch.6b8187ff2558@nixpkgs.nixlore.dev>
In-Reply-To: <428911@nixpkgs.nixlore.dev>
References: <428911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428911/commits/6b8187ff255816cef743ae9012aa5dfa7213b3d6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diffoscope/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index a3712886f8db..7d47b5b345c7 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -107,7 +107,7 @@ in
 python.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
   version = "302";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchurl {
     url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
@@ -135,6 +135,8 @@ python.pkgs.buildPythonApplication rec {
     installShellFiles
   ];
 
+  build-system = with python.pkgs; [ setuptools ];
+
   # Most of the non-Python dependencies here are optional command-line tools for various file-format parsers.
   # To help figuring out what's missing from the list, run: ./pkgs/tools/misc/diffoscope/list-missing-tools.sh
   #
