From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-browser: add cups to the library path
Date: Sat, 17 Oct 2026 23:22:25 +0000
Message-ID: <575435.patch.b721c69d5f2b@nixpkgs.nixlore.dev>
In-Reply-To: <575435@nixpkgs.nixlore.dev>
References: <575435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575435/commits/b721c69d5f2b19ece1bb9b5b360e11ff1510d2c2
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libxul dlopens libcups.so.2 to enumerate printers. It was missing from
libPath, so the print dialog listed no CUPS printers and printing was
limited to saving a PDF.
---
 pkgs/by-name/mu/mullvad-browser/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index 43e3bc33fc79..fb909d359bff 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -13,6 +13,7 @@
 
   atk,
   cairo,
+  cups,
   dbus,
   dbus-glib,
   fontconfig,
@@ -65,6 +66,7 @@ let
       alsa-lib
       atk
       cairo
+      cups
       dbus
       dbus-glib
       fontconfig
