From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _86box: use strictDeps and __structuredAttrs
Date: Fri, 30 Oct 2026 12:25:37 +0000
Message-ID: <580958.patch.bded830f5dfc@nixpkgs.nixlore.dev>
In-Reply-To: <580958@nixpkgs.nixlore.dev>
References: <580958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580958/commits/bded830f5dfc39d820b17c01571a1b5b6a2f7316
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4 Argon
---
 pkgs/by-name/_8/_86box/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_8/_86box/package.nix b/pkgs/by-name/_8/_86box/package.nix
index 9c2af3bc015f..8ced07d0f7ef 100644
--- a/pkgs/by-name/_8/_86box/package.nix
+++ b/pkgs/by-name/_8/_86box/package.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "86box";
   version = "6.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "86Box";
     repo = "86Box";
@@ -65,7 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     qt5.wrapQtAppsHook
   ]
   ++ lib.optionals enableWayland [
-    kdePackages.extra-cmake-modules
     wayland-scanner
   ];
 
@@ -91,7 +93,11 @@ stdenv.mkDerivation (finalAttrs: {
     libmpg123.dev
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib
-  ++ lib.optional enableWayland wayland
+  ++ lib.optionals enableWayland [
+    wayland
+    kdePackages.extra-cmake-modules
+    qt5.qtwayland
+  ]
   ++ lib.optionals enableVncRenderer [
     libvncserver
     libgcrypt
