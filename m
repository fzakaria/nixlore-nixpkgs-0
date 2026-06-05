From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] ttfautohint: use qt5 instead of libsForQt5.qt5
Date: Fri, 05 Jun 2026 02:05:37 +0000
Message-ID: <528188.patch.4051453c1e84@nixpkgs.nixlore.dev>
In-Reply-To: <528188@nixpkgs.nixlore.dev>
References: <528188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528188/commits/4051453c1e849d1a61fc3f6c99f42218eae31407
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttfautohint/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tt/ttfautohint/package.nix b/pkgs/by-name/tt/ttfautohint/package.nix
index ec996dbbab78..3a0d20558275 100644
--- a/pkgs/by-name/tt/ttfautohint/package.nix
+++ b/pkgs/by-name/tt/ttfautohint/package.nix
@@ -7,7 +7,7 @@
   perl,
   freetype,
   harfbuzz,
-  libsForQt5,
+  qt5,
   enableGUI ? true,
 }:
 
@@ -33,16 +33,16 @@ stdenv.mkDerivation (finalAttrs: {
     perl
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ autoreconfHook ]
-  ++ lib.optionals enableGUI [ libsForQt5.qt5.wrapQtAppsHook ];
+  ++ lib.optionals enableGUI [ qt5.wrapQtAppsHook ];
 
   buildInputs = [
     freetype
     harfbuzz
   ]
-  ++ lib.optionals enableGUI [ libsForQt5.qt5.qtbase ];
+  ++ lib.optionals enableGUI [ qt5.qtbase ];
 
   configureFlags = [
-    "--with-qt=${if enableGUI then "${libsForQt5.qt5.qtbase}/lib" else "no"}"
+    "--with-qt=${if enableGUI then "${qt5.qtbase}/lib" else "no"}"
   ]
   ++ lib.optionals (!enableGUI) [ "--without-doc" ];
 
