From: "Vladi Gergov" <vladi@gergov.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quake3e: add desktop icon
Date: Tue, 01 Sep 2026 22:17:28 +0000
Message-ID: <558930.patch.aeae30093fe0@nixpkgs.nixlore.dev>
In-Reply-To: <558930@nixpkgs.nixlore.dev>
References: <558930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558930/commits/aeae30093fe02714d224739b4b6f74583e2f5e1d
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Quake III logo ships in the source tree at code/unix/quake3.svg but was
never installed, so the generated Quake3e.desktop had no Icon= key and the
launcher entry showed a blank icon. Install the SVG into the hicolor theme
and reference it from the desktop item, matching how ioquake3 is packaged.

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/qu/quake3e/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/qu/quake3e/package.nix b/pkgs/by-name/qu/quake3e/package.nix
index 7286caf79994..4c819e87c73d 100644
--- a/pkgs/by-name/qu/quake3e/package.nix
+++ b/pkgs/by-name/qu/quake3e/package.nix
@@ -68,11 +68,16 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postInstall = ''
+    install -Dm644 code/unix/quake3.svg $out/share/icons/hicolor/scalable/apps/quake3e.svg
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = "Quake3e";
       exec = "quake3e";
       desktopName = "Quake3e";
+      icon = "quake3e";
       categories = [ "Game" ];
     })
   ];
