From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typesetter: 0.16.1 -> 0.16.5
Date: Thu, 22 Oct 2026 14:03:32 +0000
Message-ID: <577396.patch.5ed91a0fb55e@nixpkgs.nixlore.dev>
In-Reply-To: <577396@nixpkgs.nixlore.dev>
References: <577396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577396/commits/5ed91a0fb55eff36036c33a3ba577f34788eecd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typesetter/package.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ty/typesetter/package.nix b/pkgs/by-name/ty/typesetter/package.nix
index 759e9523a5bd..b14c6a5f6501 100644
--- a/pkgs/by-name/ty/typesetter/package.nix
+++ b/pkgs/by-name/ty/typesetter/package.nix
@@ -31,26 +31,37 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "typesetter";
-  version = "0.16.1";
+  version = "0.16.5";
   __structuredAttrs = true;
 
   src = fetchFromCodeberg {
     owner = "haydn";
     repo = "typesetter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3eOGQAGrVnYwC3zm9fIJzdQzeRnkuyHThcNvlFbGkJ0=";
+    hash = "sha256-fEjA8BlVsjqj9Nng9nCfmPtN3B1E+SOS6wMxbyaTEIY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-kUqobaM6IVzkqrvAdXpy9bDxXo+PxjYLdxzIvH9fp/w=";
+    hash = "sha256-arLIL1ftluVpGNI4owAHMXmcNDHMb9IxZTmlrGESn3A=";
   };
 
+  # Upstream does not install desktop/MIME files on darwin, so the corresponding post-install hooks
+  # fail there
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace meson.build \
+      --replace-fail \
+        "update_desktop_database: true" \
+        "update_desktop_database: false" \
+      --replace-fail \
+        "update_mime_database: true" \
+        "update_mime_database: false"
+  '';
+
   strictDeps = true;
 
   nativeBuildInputs = [
     cargo
-    desktop-file-utils
     gettext # msgfmt
     meson
     ninja
@@ -60,6 +71,10 @@ stdenv.mkDerivation (finalAttrs: {
     rustc
     shared-mime-info # update-mime-database
     wrapGAppsHook4
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    # Needed to install the desktop file on Linux
+    desktop-file-utils
   ];
 
   buildInputs = [
