From: "Subserial (TWI-01)" <me@subserial.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayshot: 1.3.1 -> 1.4.5
Date: Tue, 24 Feb 2026 08:12:13 +0000
Message-ID: <493595.patch.493bf7a9db19@nixpkgs.nixlore.dev>
In-Reply-To: <493595@nixpkgs.nixlore.dev>
References: <493595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493595/commits/493bf7a9db19c9ca1c20eedf677e16a5c8a22bd5
X-GitHub-Login: Subserial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayshot/package.nix | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
index e7d304b58f09..96f8701298e8 100644
--- a/pkgs/by-name/wa/wayshot/package.nix
+++ b/pkgs/by-name/wa/wayshot/package.nix
@@ -1,23 +1,36 @@
 {
   lib,
+  libgbm,
+  libjxl,
+  libGL,
   fetchFromGitHub,
+  nix-update-script,
+  pango,
+  pkg-config,
   rustPlatform,
+  wayland,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wayshot";
-  version = "1.3.1";
+  version = "1.4.5";
 
   src = fetchFromGitHub {
     owner = "waycrate";
     repo = "wayshot";
-    rev = finalAttrs.version;
-    hash = "sha256-nUpIN4WTePtFZTmKAjv0tgj4VTdZeXjoQX6am9+M3ig=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Xw3UN0linKp0jcAYYE0eX7x/bQ97gIQPDCIY9tlEhN4=";
   };
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    pango
+    libgbm
+    libjxl
+    libGL
+    wayland
+  ];
+  cargoHash = "sha256-z5cqpC+Yt0PsEj9iab+7buO+OudbtzNYJulEUE10eZY=";
 
-  cargoHash = "sha256-uKETDGi1n6VcdGCrjrnEM1sQ0vVjd/vCXMUn9Hby2m8=";
-
-  # tests are off as they are broken and pr for integration testing is still WIP
-  doCheck = false;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Native, blazing-fast screenshot tool for wlroots based compositors such as sway and river";
