From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] iconConvTools: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:12:49 +0000
Message-ID: <598343.patch.78e306782661@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/78e306782661b4b4ec8fd0f45d0c59e13cfb50d5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/iconConvTools/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ic/iconConvTools/package.nix b/pkgs/by-name/ic/iconConvTools/package.nix
index 6999fefc3e99..7b95b1b869c3 100644
--- a/pkgs/by-name/ic/iconConvTools/package.nix
+++ b/pkgs/by-name/ic/iconConvTools/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   icoutils,
 }:
 
@@ -10,7 +11,13 @@ stdenv.mkDerivation {
 
   src = ./bin;
 
-  buildInputs = [ icoutils ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of the installed scripts
+    icoutils
+  ];
 
   patchPhase = ''
     substituteInPlace extractWinRscIconsToStdFreeDesktopDir.sh \
