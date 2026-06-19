From: "Yechiel Worenklein" <41305372+yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ashell: 0.8.0 -> 0.9.0, added nix-update-script, update license
Date: Fri, 19 Jun 2026 22:28:49 +0000
Message-ID: <533450.patch.422aea3e1970@nixpkgs.nixlore.dev>
In-Reply-To: <533450@nixpkgs.nixlore.dev>
References: <533450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533450/commits/422aea3e1970018ab85a9eda8f8a5322759fd32b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jost Alemann <58050402+ddogfoodd@users.noreply.github.com>
(cherry picked from commit 88586c388144e2b628a253ce4658bd3d0d950016)
---
 pkgs/by-name/as/ashell/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/as/ashell/package.nix b/pkgs/by-name/as/ashell/package.nix
index 60c2ab0f4b5f..4beac74e9bd9 100644
--- a/pkgs/by-name/as/ashell/package.nix
+++ b/pkgs/by-name/as/ashell/package.nix
@@ -11,19 +11,20 @@
   wayland,
   udev,
   vulkan-loader,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ashell";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "MalpenZibo";
     repo = "ashell";
     tag = finalAttrs.version;
-    hash = "sha256-X9TU866PAzaf52qKsCpeJvwE0suu1lJndHNQdPg51HM=";
+    hash = "sha256-QRNEc2HNqA1tZk/jW/MXDwXda58yNlkw86SCTjH1/1w=";
   };
 
-  cargoHash = "sha256-nhYbehlgB8pzMoj39G0BHRca9mIT+0QjUaebCx+DDE0=";
+  cargoHash = "sha256-bLZcRASBGV9Y/QlDVBdOl2ElZDLI1KUAh5MlOsjmlKs=";
 
   nativeBuildInputs = [
     pkg-config
@@ -45,10 +46,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ finalAttrs.runtimeDependencies;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Ready to go Wayland status bar for Hyprland";
     homepage = "https://github.com/MalpenZibo/ashell";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Plus;
     mainProgram = "ashell";
     maintainers = with lib.maintainers; [ justdeeevin ];
     platforms = lib.platforms.linux;
