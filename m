From: "fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mpd-notification: add updateScript
Date: Mon, 07 Dec 2026 13:59:36 +0000
Message-ID: <598773.patch.73aa6e3d1c2f@nixpkgs.nixlore.dev>
In-Reply-To: <598773@nixpkgs.nixlore.dev>
References: <598773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598773/commits/73aa6e3d1c2fd9ca24f01d13d5d15678842d2d8a
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd-notification/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mp/mpd-notification/package.nix b/pkgs/by-name/mp/mpd-notification/package.nix
index 91fe9d4304b9..83a24c21c042 100644
--- a/pkgs/by-name/mp/mpd-notification/package.nix
+++ b/pkgs/by-name/mp/mpd-notification/package.nix
@@ -10,6 +10,7 @@
   libmpdclient,
   discount,
   systemdLibs,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -53,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace systemd/mpd-notification.service --replace /usr $out
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Notifications for mpd";
     homepage = "https://github.com/eworm-de/mpd-notification";
