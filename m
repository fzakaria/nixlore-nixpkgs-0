From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fclones-gui: add nix-update-script
Date: Tue, 16 Dec 2025 13:00:33 +0000
Message-ID: <471338.patch.68753365e659@nixpkgs.nixlore.dev>
In-Reply-To: <471338@nixpkgs.nixlore.dev>
References: <471338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471338/commits/68753365e6590f02fbc06b8ccda744472ef6a771
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fclones-gui/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fc/fclones-gui/package.nix b/pkgs/by-name/fc/fclones-gui/package.nix
index 6d8e0cee5182..fe30c972528d 100644
--- a/pkgs/by-name/fc/fclones-gui/package.nix
+++ b/pkgs/by-name/fc/fclones-gui/package.nix
@@ -7,6 +7,7 @@
   gdk-pixbuf,
   gtk4,
   libadwaita,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -40,6 +41,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm 0644 snap/gui/fclones-gui.png -t $out/share/icons/hicolor/256x256/apps
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Interactive duplicate file remover";
     mainProgram = "fclones-gui";
