From: "Dan Lock" <codenil@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] walker: 0.13.26 -> 2.2.0
Date: Wed, 08 Oct 2025 09:59:47 +0000
Message-ID: <449843.patch.5eb3a96298a5@nixpkgs.nixlore.dev>
In-Reply-To: <449843@nixpkgs.nixlore.dev>
References: <449843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449843/commits/5eb3a96298a5c0f7da9a5a3099534a7501b06c96
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/walker/package.nix | 37 +++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/wa/walker/package.nix b/pkgs/by-name/wa/walker/package.nix
index 9317933de3ab..f41ccb991a69 100644
--- a/pkgs/by-name/wa/walker/package.nix
+++ b/pkgs/by-name/wa/walker/package.nix
@@ -1,30 +1,34 @@
 {
   lib,
-  buildGoModule,
+  rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  vips,
+  protobuf,
+  glib,
   gobject-introspection,
   wrapGAppsHook4,
   gtk4,
   gtk4-layer-shell,
+  gdk-pixbuf,
+  graphene,
+  cairo,
+  pango,
+  poppler,
   nix-update-script,
-  libqalculate,
 }:
 
-buildGoModule rec {
+rustPlatform.buildRustPackage rec {
   pname = "walker";
-  version = "0.13.26";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "abenz1267";
     repo = "walker";
     rev = "v${version}";
-    hash = "sha256-LslpfHXj31Lvq+26ZDzCTaGBbxmp7yXlgKT+uwUEEts=";
+    hash = "sha256-cSRd4ncUWjB59nRqY0X0eXioOIL7q7PwgOQggE54lTI=";
   };
 
-  vendorHash = "sha256-N7lNxO/l3E1BlSSbSiQjrDPy2sWwk4G4JYlUArmMJxs=";
-  subPackages = [ "cmd/walker.go" ];
+  cargoHash = "sha256-Nm7KxZBvQOk4gOJCtMyMVASepJDrVmogHqv6Tc1r33Q=";
 
   passthru.updateScript = nix-update-script { };
 
@@ -32,21 +36,26 @@ buildGoModule rec {
     pkg-config
     gobject-introspection
     wrapGAppsHook4
+    protobuf
   ];
 
   buildInputs = [
+    glib
     gtk4
-    vips
     gtk4-layer-shell
-    libqalculate
+    gdk-pixbuf
+    graphene
+    cairo
+    pango
+    poppler
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Wayland-native application runner";
     homepage = "https://github.com/abenz1267/walker";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ donovanglover ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ donovanglover ];
     mainProgram = "walker";
   };
 }
