From: "ZariTen" <zariten0@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] samrewritten: 20251229.1 -> 1.2.3
Date: Thu, 02 Apr 2026 13:24:23 +0000
Message-ID: <506021.patch.d054b4f5a6d4@nixpkgs.nixlore.dev>
In-Reply-To: <506021@nixpkgs.nixlore.dev>
References: <506021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506021/commits/d054b4f5a6d47b98dce3070692bbdac73aae39ea
X-GitHub-Login: ZariTen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samrewritten/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/samrewritten/package.nix b/pkgs/by-name/sa/samrewritten/package.nix
index 2931c09606fa..f282f60c539c 100644
--- a/pkgs/by-name/sa/samrewritten/package.nix
+++ b/pkgs/by-name/sa/samrewritten/package.nix
@@ -3,7 +3,6 @@
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
-
   # Deps
   gdk-pixbuf,
   glib,
@@ -31,6 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doCheck = false;
 
   nativeBuildInputs = [
+    glib
     pkg-config
     wrapGAppsHook4
   ];
@@ -44,6 +44,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pango
   ];
 
+  postInstall = ''
+    install -Dm644 assets/org.samrewritten.SamRewritten.gschema.xml \
+      $out/share/glib-2.0/schemas/org.samrewritten.SamRewritten.gschema.xml
+    glib-compile-schemas $out/share/glib-2.0/schemas
+  '';
+
   env.PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";
 
   passthru.updateScript = nix-update-script { };
