From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rayburst: add missing system lib
Date: Sat, 07 Nov 2026 09:33:38 +0000
Message-ID: <584351.patch.8b45aae9a003@nixpkgs.nixlore.dev>
In-Reply-To: <584351@nixpkgs.nixlore.dev>
References: <584351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584351/commits/8b45aae9a0034252261c8d393ffe5aa3344527fd
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rayburst/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rayburst/package.nix b/pkgs/by-name/ra/rayburst/package.nix
index 49cb5938f03b..a45e8e07de25 100644
--- a/pkgs/by-name/ra/rayburst/package.nix
+++ b/pkgs/by-name/ra/rayburst/package.nix
@@ -16,6 +16,7 @@
   openssl,
   webkitgtk_4_1,
   libayatana-appindicator,
+  sqlite,
   actool,
   wrapGAppsHook4,
   desktop-file-utils,
@@ -69,7 +70,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # we don't want to wrap aria2c
   dontWrapGApps = true;
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    sqlite
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     glib-networking
     openssl
     webkitgtk_4_1
