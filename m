From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] venator: fix build with system sqlite
Date: Wed, 11 Nov 2026 18:35:54 +0000
Message-ID: <586847.patch.424fefb03ffb@nixpkgs.nixlore.dev>
In-Reply-To: <586847@nixpkgs.nixlore.dev>
References: <586847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586847/commits/424fefb03ffb058bf80d7701ca8f0e4e64d30d04
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/venator/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/venator/package.nix b/pkgs/by-name/ve/venator/package.nix
index 602ab1ba8c56..4d59d5bb50c8 100644
--- a/pkgs/by-name/ve/venator/package.nix
+++ b/pkgs/by-name/ve/venator/package.nix
@@ -8,6 +8,7 @@
   npmHooks,
   pkg-config,
   rustPlatform,
+  sqlite,
   stdenv,
   webkitgtk_4_1,
   wrapGAppsHook4,
@@ -51,7 +52,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    sqlite
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     glib-networking
     webkitgtk_4_1
   ];
