From: "Christian Kruse" <cjk@defunct.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamviewer: fix screen sharing by adding pipewire to LD_LIBRARY_PATH
Date: Tue, 08 Sep 2026 14:32:45 +0000
Message-ID: <561287.patch.81b89fa2df35@nixpkgs.nixlore.dev>
In-Reply-To: <561287@nixpkgs.nixlore.dev>
References: <561287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561287/commits/81b89fa2df358e20a8e68967c49133bfb2bb3168
X-GitHub-Login: ckruse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TeamViewer_Desktop dlopen()s libpipewire-0.3.so.0 at runtime, but the library
was not in any of its search paths. As a result, incoming connections were
refused with "Session is not ready for screen sharing".

autoPatchelfHook does not detect this runtime dependency, leaving the package
incomplete. Add pipewire to the wrapper's LD_LIBRARY_PATH.
---
 pkgs/by-name/te/teamviewer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
index 26e4e9d2dbfc..2ec51d71b680 100644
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
