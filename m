From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] quick-webapps: 1.0.2 -> 2.0.1
Date: Sat, 01 Nov 2025 15:14:57 +0000
Message-ID: <457561.patch.34c77f321123@nixpkgs.nixlore.dev>
In-Reply-To: <457561@nixpkgs.nixlore.dev>
References: <457561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457561/commits/34c77f32112380f33eac2fe65f7300104e76ebcc
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quick-webapps/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/qu/quick-webapps/package.nix b/pkgs/by-name/qu/quick-webapps/package.nix
index 6f62c5f7a1e3..af63fa99f665 100644
--- a/pkgs/by-name/qu/quick-webapps/package.nix
+++ b/pkgs/by-name/qu/quick-webapps/package.nix
@@ -8,23 +8,25 @@
   pkg-config,
   libcosmicAppHook,
 
-  libxkbcommon,
+  glib,
+  gtk3,
   openssl,
+  webkitgtk_4_1,
 
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "quick-webapps";
-  version = "1.0.2";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "cosmic-utils";
     repo = "web-apps";
     tag = finalAttrs.version;
-    hash = "sha256-yd4lALm7eG4NxrvaduZC1SZEE83j/nRsG2ufrfUMJJM=";
+    hash = "sha256-vWEa6mSK8lhqHRU/Zgi2HUGIs37G7E28AEEWj7TSaPc=";
   };
 
-  cargoHash = "sha256-gg8WCzKbpFT8SRzMxC7ezvv+uN9IpIbGy/yytFC9uaM=";
+  cargoHash = "sha256-bwoG4KMB8JQHE+dc3X2OHDDmg1jWBfXMcR68bbCq/Ag=";
 
   nativeBuildInputs = [
     just
@@ -33,8 +35,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    libxkbcommon
+    glib
+    gtk3
     openssl
+    (lib.getDev webkitgtk_4_1)
   ];
 
   env.VERGEN_GIT_SHA = finalAttrs.src.tag;
@@ -48,7 +52,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     (placeholder "out")
     "--set"
     "bin-src"
-    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/quick-webapps"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/dev-heppen-webapps"
+    "--set"
+    "webview-src"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/dev-heppen-webapps-webview"
   ];
 
   passthru.updateScript = nix-update-script { };
@@ -59,6 +66,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ pluiedev ];
-    mainProgram = "quick-webapps";
+    mainProgram = "dev.heppen.webapps";
   };
 })
