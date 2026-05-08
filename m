From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/39] autorandr: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:50:07 +0000
Message-ID: <518115.patch.466ec36e6a59@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/466ec36e6a59ac2e81f591ee4905a04765610c16
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autorandr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/autorandr/package.nix b/pkgs/by-name/au/autorandr/package.nix
index 971e4d350802..b6857f6c3fff 100644
--- a/pkgs/by-name/au/autorandr/package.nix
+++ b/pkgs/by-name/au/autorandr/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   systemd,
   xrandr,
@@ -9,7 +9,7 @@
   udevCheckHook,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "autorandr";
   version = "1.15";
   pyproject = false;
@@ -26,7 +26,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     desktop-file-utils
     udevCheckHook
   ];
-  propagatedBuildInputs = with python3.pkgs; [ packaging ];
+  propagatedBuildInputs = with python3Packages; [ packaging ];
 
   buildPhase = ''
     substituteInPlace autorandr.py \
