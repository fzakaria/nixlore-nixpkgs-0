From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tautulli: 2.17.1 -> 2.17.2
Date: Thu, 12 Nov 2026 05:27:02 +0000
Message-ID: <587028.patch.0e896eccfd46@nixpkgs.nixlore.dev>
In-Reply-To: <587028@nixpkgs.nixlore.dev>
References: <587028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587028/commits/0e896eccfd46a8e31d5850dfca8affebd2047b30
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a7b4affbe737688bfc6e1283b729a848fa770b3)
---
 pkgs/by-name/ta/tautulli/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tautulli/package.nix b/pkgs/by-name/ta/tautulli/package.nix
index 5aaf3a2a0208..3b2d48192f67 100644
--- a/pkgs/by-name/ta/tautulli/package.nix
+++ b/pkgs/by-name/ta/tautulli/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tautulli";
-  version = "2.17.1";
+  version = "2.17.2";
   pyproject = false;
 
   pythonPath = [ python3Packages.setuptools ];
@@ -20,9 +20,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "Tautulli";
     repo = "Tautulli";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-aD8kolDD1CpGiPmTzEA8Ft0PEdkhzDuR1z5LFHeXIZs=";
+    sha256 = "sha256-BtKVGXJijxGK3CH0J49WKxBFG0pAp+zAw7YIJ4w5PCk=";
   };
 
+  postPatch = ''
+    substituteInPlace plexpy/config.py \
+      --replace-fail "'CHECK_GITHUB': (int, 'General', 1)" "'CHECK_GITHUB': (int, 'General', 0)"
+  '';
+
   installPhase = ''
     runHook preInstall
 
