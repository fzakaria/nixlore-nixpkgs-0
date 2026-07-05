From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.mpv: fix build
Date: Sun, 05 Jul 2026 19:46:41 +0000
Message-ID: <538764.patch.7e69650f2cc4@nixpkgs.nixlore.dev>
In-Reply-To: <538764@nixpkgs.nixlore.dev>
References: <538764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538764/commits/7e69650f2cc4fa76bad8850794d65117386cfbea
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3.13-mpv> 3.534 [v] vo/x11: Assuming -nan FPS for display sync.
python3.13-mpv> ----------------------------- Captured stderr call -----------------------------
python3.13-mpv> Fontconfig error: Cannot load default config file: No such file: (null)
python3.13-mpv> Fontconfig error: Cannot load default config file: No such file: (null)
python3.13-mpv>
python3.13-mpv> Fontconfig error: No writable cache directories
python3.13-mpv>         /var/cache/fontconfig
python3.13-mpv>         /homeless-shelter/.cache/fontconfig
python3.13-mpv>
python3.13-mpv> Fontconfig error: No writable cache directories
python3.13-mpv>         /var/cache/fontconfig
python3.13-mpv>         /homeless-shelter/.cache/fontconfig
---
 pkgs/development/python-modules/mpv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mpv/default.nix b/pkgs/development/python-modules/mpv/default.nix
index 892f0726382c..54a9cb4e80cb 100644
--- a/pkgs/development/python-modules/mpv/default.nix
+++ b/pkgs/development/python-modules/mpv/default.nix
@@ -7,6 +7,7 @@
   setuptools,
   pytestCheckHook,
   pyvirtualdisplay,
+  writableTmpDirAsHomeHook,
   xvfb,
 }:
 
@@ -35,6 +36,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pyvirtualdisplay
+    writableTmpDirAsHomeHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     xvfb
