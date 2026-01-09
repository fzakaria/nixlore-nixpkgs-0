From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oku: use system oniguruma and fix build with gcc15
Date: Fri, 09 Jan 2026 08:30:04 +0000
Message-ID: <478324.patch.17a3ae7d07e8@nixpkgs.nixlore.dev>
In-Reply-To: <478324@nixpkgs.nixlore.dev>
References: <478324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478324/commits/17a3ae7d07e8a7e8fb187fd6cdec338271d33faa
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ok/oku/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ok/oku/package.nix b/pkgs/by-name/ok/oku/package.nix
index 8b2a87d90e2f..37a80f0c7efe 100644
--- a/pkgs/by-name/ok/oku/package.nix
+++ b/pkgs/by-name/ok/oku/package.nix
@@ -9,6 +9,7 @@
   gtk4,
   hicolor-icon-theme,
   libadwaita,
+  oniguruma,
   pango,
   webkitgtk_6_0,
   nix-update-script,
@@ -45,10 +46,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gtk4
     hicolor-icon-theme
     libadwaita
+    oniguruma
     pango
     webkitgtk_6_0
   ];
 
+  # use system oniguruma since the bundled one fails to build with gcc15
+  env.RUSTONIG_SYSTEM_LIBONIG = 1;
+
   # the program expects icons to be installed but the
   # program does not install them itself
   postInstall = ''
