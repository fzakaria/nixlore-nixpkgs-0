From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "walker: 0.13.26 -> 2.2.0"
Date: Sat, 11 Oct 2025 12:25:11 +0000
Message-ID: <450981.patch.e36d2d5712f1@nixpkgs.nixlore.dev>
In-Reply-To: <450981@nixpkgs.nixlore.dev>
References: <450981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450981/commits/e36d2d5712f1cee0ad1258cd55a808ae779ce965
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/walker/package.nix | 37 +++++++++++-------------------
 1 file changed, 14 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/wa/walker/package.nix b/pkgs/by-name/wa/walker/package.nix
index f41ccb991a69..9317933de3ab 100644
--- a/pkgs/by-name/wa/walker/package.nix
+++ b/pkgs/by-name/wa/walker/package.nix
@@ -1,34 +1,30 @@
 {
   lib,
-  rustPlatform,
+  buildGoModule,
   fetchFromGitHub,
   pkg-config,
-  protobuf,
-  glib,
+  vips,
   gobject-introspection,
   wrapGAppsHook4,
   gtk4,
   gtk4-layer-shell,
-  gdk-pixbuf,
-  graphene,
-  cairo,
-  pango,
-  poppler,
   nix-update-script,
+  libqalculate,
 }:
 
-rustPlatform.buildRustPackage rec {
+buildGoModule rec {
   pname = "walker";
-  version = "2.2.0";
+  version = "0.13.26";
 
   src = fetchFromGitHub {
     owner = "abenz1267";
     repo = "walker";
     rev = "v${version}";
-    hash = "sha256-cSRd4ncUWjB59nRqY0X0eXioOIL7q7PwgOQggE54lTI=";
+    hash = "sha256-LslpfHXj31Lvq+26ZDzCTaGBbxmp7yXlgKT+uwUEEts=";
   };
 
-  cargoHash = "sha256-Nm7KxZBvQOk4gOJCtMyMVASepJDrVmogHqv6Tc1r33Q=";
+  vendorHash = "sha256-N7lNxO/l3E1BlSSbSiQjrDPy2sWwk4G4JYlUArmMJxs=";
+  subPackages = [ "cmd/walker.go" ];
 
   passthru.updateScript = nix-update-script { };
 
@@ -36,26 +32,21 @@ rustPlatform.buildRustPackage rec {
     pkg-config
     gobject-introspection
     wrapGAppsHook4
-    protobuf
   ];
 
   buildInputs = [
-    glib
     gtk4
+    vips
     gtk4-layer-shell
-    gdk-pixbuf
-    graphene
-    cairo
-    pango
-    poppler
+    libqalculate
   ];
 
-  meta = {
+  meta = with lib; {
     description = "Wayland-native application runner";
     homepage = "https://github.com/abenz1267/walker";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ donovanglover ];
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ donovanglover ];
     mainProgram = "walker";
   };
 }
