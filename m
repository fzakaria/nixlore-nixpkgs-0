From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino-ota: refactor and rename from arduinoOTA
Date: Sun, 08 Feb 2026 14:30:18 +0000
Message-ID: <488353.patch.f58900406189@nixpkgs.nixlore.dev>
In-Reply-To: <488353@nixpkgs.nixlore.dev>
References: <488353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488353/commits/f58900406189046bc56ea84db7a85a00dec07e0e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename to kebap-case to fit package naming conventions.
I didn't go with arduinoota because the repeated o
feels weird.
---
 pkgs/by-name/ar/arduino-ota/package.nix | 35 +++++++++++++++++++++++++
 pkgs/by-name/ar/arduinoOTA/package.nix  | 35 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 3 files changed, 36 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/ar/arduino-ota/package.nix
 delete mode 100644 pkgs/by-name/ar/arduinoOTA/package.nix

diff --git a/pkgs/by-name/ar/arduino-ota/package.nix b/pkgs/by-name/ar/arduino-ota/package.nix
new file mode 100644
index 000000000000..d296a6ef4a61
--- /dev/null
+++ b/pkgs/by-name/ar/arduino-ota/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "arduino-ota";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "arduino";
+    repo = "arduinoOTA";
+    tag = finalAttrs.version;
+    hash = "sha256-HaNMkeV/PDEotYp8+rUKFaBxGbZO8qA99Yp2sa6glz8=";
+  };
+
+  vendorHash = null;
+
+  postPatch = ''
+    substituteInPlace version/version.go \
+      --replace-fail 'versionString        = ""' 'versionString        = "${finalAttrs.version}"'
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/arduino/arduinoOTA";
+    description = "Tool for uploading programs to Arduino boards over a network";
+    mainProgram = "arduinoOTA";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ poelzi ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ar/arduinoOTA/package.nix b/pkgs/by-name/ar/arduinoOTA/package.nix
deleted file mode 100644
index e6ab848431c8..000000000000
--- a/pkgs/by-name/ar/arduinoOTA/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-buildGoModule (finalAttrs: {
-  pname = "arduinoOTA";
-  version = "1.4.1";
-
-  src = fetchFromGitHub {
-    owner = "arduino";
-    repo = "arduinoOTA";
-    tag = finalAttrs.version;
-    hash = "sha256-HaNMkeV/PDEotYp8+rUKFaBxGbZO8qA99Yp2sa6glz8=";
-  };
-
-  vendorHash = null;
-
-  postPatch = ''
-    substituteInPlace version/version.go \
-      --replace 'versionString        = ""' 'versionString        = "${finalAttrs.version}"'
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    homepage = "https://github.com/arduino/arduinoOTA";
-    description = "Tool for uploading programs to Arduino boards over a network";
-    mainProgram = "arduinoOTA";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ poelzi ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..099d58ba502d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -315,6 +315,7 @@ mapAliases {
   archivebox = throw "archivebox has been removed, since the packaged version was stuck on django 3."; # Added 2025-08-01
   archiver = throw "archiver has been removed, as it has been unmaintained upstream since November 2024"; # Added 2026-01-15
   ardour_7 = throw "ardour_7 has been removed because it relies on gtk2, please use ardour instead."; # Added 2025-10-04
+  arduinoOTA = warnAlias "'arduinoOTA' has been renamed to 'arduino-ota'" arduino-ota; # Added 2026-02-08
   argo = throw "'argo' has been renamed to/replaced by 'argo-workflows'"; # Converted to throw 2025-10-27
   aria = throw "'aria' has been renamed to/replaced by 'aria2'"; # Converted to throw 2025-10-27
   arrayfire = throw "arrayfire was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
