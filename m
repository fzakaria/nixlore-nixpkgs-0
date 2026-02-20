From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sddm-astronaut: add nix-update-script with version branch
Date: Fri, 20 Feb 2026 01:33:25 +0000
Message-ID: <492325.patch.5bc013aed0f6@nixpkgs.nixlore.dev>
In-Reply-To: <492325@nixpkgs.nixlore.dev>
References: <492325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492325/commits/5bc013aed0f64d5513c0b537dd5e9fe67792489f
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sddm-astronaut/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sd/sddm-astronaut/package.nix b/pkgs/by-name/sd/sddm-astronaut/package.nix
index 45c69844946b..f322551d64c6 100644
--- a/pkgs/by-name/sd/sddm-astronaut/package.nix
+++ b/pkgs/by-name/sd/sddm-astronaut/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   kdePackages,
   formats,
+  nix-update-script,
   themeConfig ? null,
   embeddedTheme ? "astronaut",
 }:
@@ -46,6 +47,8 @@ stdenvNoCC.mkDerivation {
     ln -sf ${configFile} ${basePath}/Themes/${embeddedTheme}.conf.user
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Modern looking qt6 sddm theme";
     homepage = "https://github.com/Keyitdev/sddm-astronaut-theme";
