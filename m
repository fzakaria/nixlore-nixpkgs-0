From: "gegnep" <96670443+gegnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gale: fix build with system aws-lc and sqlite
Date: Mon, 09 Nov 2026 03:43:10 +0000
Message-ID: <585251.patch.f9b8be1adddb@nixpkgs.nixlore.dev>
In-Reply-To: <585251@nixpkgs.nixlore.dev>
References: <585251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585251/commits/f9b8be1adddb99657eb50ab560a66d295ef6d6f5
X-GitHub-Login: gegnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargoSetupHook now exports AWS_LC_SYS_USE_SYSTEM=1 and unbundles other
-sys crates, so aws-lc-sys panics without a system aws-lc, and
libsqlite3-sys then fails to link -lsqlite3. Add both to buildInputs.

Assisted-by: Claude (Claude Opus 5.5)
---
 pkgs/by-name/ga/gale/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
index 1a6e087d411d..f72065faefae 100644
--- a/pkgs/by-name/ga/gale/package.nix
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -14,9 +14,11 @@
   pkg-config,
   wrapGAppsHook3,
 
+  aws-lc,
   glib-networking,
   libsoup_3,
   openssl,
+  sqlite,
   webkitgtk_4_1,
 
   nix-update-script,
@@ -88,9 +90,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     glib-networking # needed to load icons
     libsoup_3
     openssl
+    sqlite
     webkitgtk_4_1
   ];
 
