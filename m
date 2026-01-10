From: "Edward Wawrzynski" <edward.wawrzynski@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azahar: support org.gtk.Settings.FileChooser
Date: Sat, 10 Jan 2026 06:33:10 +0000
Message-ID: <478648.patch.2dadf947f676@nixpkgs.nixlore.dev>
In-Reply-To: <478648@nixpkgs.nixlore.dev>
References: <478648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478648/commits/2dadf947f6769ea2bc491896975253258afb6faf
X-GitHub-Login: powerofthe69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azahar/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 9f696c48b8a6..b1853e96cd66 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -34,6 +34,8 @@
   xorg,
   enableQtTranslations ? true,
   qt6,
+  gtk3,
+  gsettings-desktop-schemas,
   enableCubeb ? true,
   cubeb,
   useDiscordRichPresence ? true,
@@ -152,6 +154,13 @@ stdenv.mkDerivation (finalAttrs: {
     (cmakeBool "ENABLE_SSE42" enableSSE42)
   ];
 
+  preFixup = ''
+    qtWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
+      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
+    )
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
