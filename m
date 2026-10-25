From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodi: use cacert bundle instead of vendored CA bundle
Date: Sun, 25 Oct 2026 11:52:57 +0000
Message-ID: <578767.patch.c8557c21ff16@nixpkgs.nixlore.dev>
In-Reply-To: <578767@nixpkgs.nixlore.dev>
References: <578767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578767/commits/c8557c21ff168aefeee3614b634eaace5665cd9f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5) with patchix
(cherry picked from commit 2b52806987c47837c0bd90ffba4a088d3d8b3d31)
---
 pkgs/applications/video/kodi/unwrapped.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 7f21512e4bba..33a1c1cdb210 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -75,6 +75,7 @@
   libcrossguid,
   libmicrohttpd,
   bluez,
+  cacert,
   doxygen,
   giflib,
   glib,
@@ -505,6 +506,9 @@ stdenv.mkDerivation (
 
       substituteInPlace $out/share/xsessions/kodi.desktop \
         --replace kodi-standalone $out/bin/kodi-standalone
+
+      rm $out/share/kodi/system/certs/cacert.pem
+      ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/kodi/system/certs/cacert.pem
     '';
 
     doInstallCheck = true;
