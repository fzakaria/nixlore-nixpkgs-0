From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor-browser: add cups to the library path
Date: Sat, 17 Oct 2026 23:22:23 +0000
Message-ID: <575434.patch.dd73d7c97e41@nixpkgs.nixlore.dev>
In-Reply-To: <575434@nixpkgs.nixlore.dev>
References: <575434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575434/commits/dd73d7c97e41195ddb53d4d3088ad234a9f3d8cb
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libxul dlopens libcups.so.2 to enumerate printers. It was missing from
libPath, so the print dialog listed no CUPS printers and printing was
limited to saving a PDF.
---
 pkgs/by-name/to/tor-browser/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 8bc8f9d74f06..bafb2e496dba 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -13,6 +13,7 @@
 
   atk,
   cairo,
+  cups,
   dbus,
   dbus-glib,
   fontconfig,
@@ -70,6 +71,7 @@ let
       alsa-lib
       atk
       cairo
+      cups
       dbus
       dbus-glib
       fontconfig
