From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfortivpn-webview-qt: 1.2.3 -> 1.3.0
Date: Tue, 07 Jul 2026 15:53:37 +0000
Message-ID: <539313.patch.64b6f7cbd970@nixpkgs.nixlore.dev>
In-Reply-To: <539313@nixpkgs.nixlore.dev>
References: <539313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539313/commits/64b6f7cbd970428f1a937d6c9556205d797fd8b1
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gm-vm/openfortivpn-webview/releases/tag/v1.3.0-qt

Assisted-by: pi coding agent / Mika (OpenAI GPT-5.5)
---
 pkgs/by-name/op/openfortivpn-webview-qt/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openfortivpn-webview-qt/package.nix b/pkgs/by-name/op/openfortivpn-webview-qt/package.nix
index de5e04521282..0f140a8bd988 100644
--- a/pkgs/by-name/op/openfortivpn-webview-qt/package.nix
+++ b/pkgs/by-name/op/openfortivpn-webview-qt/package.nix
@@ -2,23 +2,24 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  cmake,
   qt6Packages,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "openfortivpn-webview-qt";
-  version = "1.2.3";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "gm-vm";
     repo = "openfortivpn-webview";
-    rev = "v${finalAttrs.version}-electron";
-    hash = "sha256-jGDCFdqRfnYwUgVs3KO1pDr52JgkYVRHi2KvABaZFl4=";
+    rev = "v${finalAttrs.version}-qt";
+    hash = "sha256-TohrOgLzvxmUsRVV36XHgE9ul38CjU/qKF+LZOZQieE=";
   };
   sourceRoot = "${finalAttrs.src.name}/openfortivpn-webview-qt";
 
   nativeBuildInputs = [
+    cmake
     qt6Packages.wrapQtAppsHook
-    qt6Packages.qmake
   ];
   buildInputs = [ qt6Packages.qtwebengine ];
   installPhase = ''
