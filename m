From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] alsa-plugins: provide update script
Date: Thu, 24 Jul 2025 14:22:58 +0000
Message-ID: <428074.patch.39d5546b41cf@nixpkgs.nixlore.dev>
In-Reply-To: <428074@nixpkgs.nixlore.dev>
References: <428074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428074/commits/39d5546b41cf93c4de6035bda5a2d784f3f9db84
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-plugins/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/al/alsa-plugins/package.nix b/pkgs/by-name/al/alsa-plugins/package.nix
index 40a93c2d8568..3526282d63de 100644
--- a/pkgs/by-name/al/alsa-plugins/package.nix
+++ b/pkgs/by-name/al/alsa-plugins/package.nix
@@ -9,6 +9,7 @@
   libogg,
   libpulseaudio,
   speexdsp,
+  directoryListingUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,6 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
     speexdsp
   ];
 
+  passthru.updateScript = directoryListingUpdater {
+    url = "https://alsa-project.org/files/pub/plugins/";
+  };
+
   meta = {
     description = "Various plugins for ALSA";
     homepage = "http://alsa-project.org/";
