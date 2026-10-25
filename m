From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodi: use cacert bundle instead of vendored CA bundle
Date: Sun, 25 Oct 2026 01:34:44 +0000
Message-ID: <578592.patch.2b52806987c4@nixpkgs.nixlore.dev>
In-Reply-To: <578592@nixpkgs.nixlore.dev>
References: <578592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578592/commits/2b52806987c47837c0bd90ffba4a088d3d8b3d31
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5) with patchix
---
 pkgs/applications/video/kodi/unwrapped.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 32265a9b47bf..c669317bceaf 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -76,6 +76,7 @@
   libcrossguid,
   libmicrohttpd,
   bluez,
+  cacert,
   doxygen,
   giflib,
   glib,
@@ -524,6 +525,9 @@ stdenv.mkDerivation (
 
       substituteInPlace $out/share/xsessions/kodi.desktop \
         --replace kodi-standalone $out/bin/kodi-standalone
+
+      rm $out/share/kodi/system/certs/cacert.pem
+      ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/kodi/system/certs/cacert.pem
     '';
 
     doInstallCheck = true;
