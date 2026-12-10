From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mypaint: fix build
Date: Thu, 10 Dec 2026 22:59:05 +0000
Message-ID: <600541.patch.593db0c1a204@nixpkgs.nixlore.dev>
In-Reply-To: <600541@nixpkgs.nixlore.dev>
References: <600541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600541/commits/593db0c1a20483f878ef1c95664275da15e26306
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix copied from
https://github.com/NixOS/nixpkgs/pull/573723#issuecomment-7467249757,
thanks UlyssesZh!

(cherry picked from commit 1a671df1ac3bd25f6357f9eb426370f0b92a15ed)
---
 pkgs/by-name/my/mypaint/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/my/mypaint/package.nix b/pkgs/by-name/my/mypaint/package.nix
index 59aa45b1bf1d..f8821ac89258 100644
--- a/pkgs/by-name/my/mypaint/package.nix
+++ b/pkgs/by-name/my/mypaint/package.nix
@@ -106,6 +106,10 @@ buildPythonApplication (finalAttrs: {
   postPatch = ''
     substituteInPlace lib/glib.py gui/device.py gui/inputtestwindow.py \
       --replace-fail .value_name .name
+
+    # SWIG 4.5 no longer provides Python 2 compatibility macros.
+    substituteInPlace lib/tiledsurface.hpp \
+      --replace-fail PyString_FromString PyUnicode_FromString
   '';
 
   nativeBuildInputs = [
