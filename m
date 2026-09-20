From: "Christian Kruse" <cjk@defunct.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamviewer: fix screen sharing by adding pipewire to LD_LIBRARY_PATH
Date: Sun, 20 Sep 2026 01:29:58 +0000
Message-ID: <565098.patch.ff7a8ef401f6@nixpkgs.nixlore.dev>
In-Reply-To: <565098@nixpkgs.nixlore.dev>
References: <565098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565098/commits/ff7a8ef401f645781420035e06c932a2dd0c7c08
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TeamViewer_Desktop dlopen()s libpipewire-0.3.so.0 at runtime, but the library
was not in any of its search paths. As a result, incoming connections were
refused with "Session is not ready for screen sharing".

autoPatchelfHook does not detect this runtime dependency, leaving the package
incomplete. Add pipewire to the wrapper's LD_LIBRARY_PATH.

(cherry picked from commit 81b89fa2df358e20a8e68967c49133bfb2bb3168)
---
 pkgs/by-name/te/teamviewer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
index 51953fad79ee..e96adfcbaf4d 100644
--- a/pkgs/by-name/te/teamviewer/package.nix
+++ b/pkgs/by-name/te/teamviewer/package.nix
@@ -20,6 +20,7 @@
   icu63,
   nss,
   minizip,
+  pipewire,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -131,6 +132,8 @@ stdenv.mkDerivation (finalAttrs: {
         libxfixes
         dbus
         icu63
+        # dlopen'd by TeamViewer_Desktop for the Wayland ScreenCast portal
+        pipewire
       ]
     }"
   ];
