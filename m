From: "bokicoder" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission_4-gtk: add `libayatana-appindicator` dependency for system tray icon
Date: Fri, 22 May 2026 08:03:30 +0000
Message-ID: <522944.patch.ea7bf4f7d094@nixpkgs.nixlore.dev>
In-Reply-To: <522944@nixpkgs.nixlore.dev>
References: <522944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522944/commits/ea7bf4f7d094917b301a3110ea58904cd5ab5904
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transmission_4/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tr/transmission_4/package.nix b/pkgs/by-name/tr/transmission_4/package.nix
index 40b2bb89776a..cd79a8bb1f04 100644
--- a/pkgs/by-name/tr/transmission_4/package.nix
+++ b/pkgs/by-name/tr/transmission_4/package.nix
@@ -27,6 +27,7 @@
   enableGTK3 ? false,
   gtkmm3,
   libpthread-stubs,
+  libayatana-appindicator,
   wrapGAppsHook3,
   enableQt5 ? false,
   enableQt6 ? false,
@@ -188,6 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals enableGTK3 [
     gtkmm3
     libpthread-stubs
+    libayatana-appindicator
   ]
   ++ optionals enableSystemd [ systemd ]
   ++ optionals stdenv.hostPlatform.isLinux [ inotify-tools ];
