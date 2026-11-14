From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owmods-gui: fix darwin build
Date: Sat, 14 Nov 2026 14:43:32 +0000
Message-ID: <588207.patch.63333027cf11@nixpkgs.nixlore.dev>
In-Reply-To: <588207@nixpkgs.nixlore.dev>
References: <588207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588207/commits/63333027cf11201669273e4e11cc6b54a4667d6e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ow/owmods-gui/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/owmods-gui/package.nix b/pkgs/by-name/ow/owmods-gui/package.nix
index 2461d053fc68..c241e851263c 100644
--- a/pkgs/by-name/ow/owmods-gui/package.nix
+++ b/pkgs/by-name/ow/owmods-gui/package.nix
@@ -17,6 +17,7 @@
   mono,
   jq,
   aws-lc,
+  zstd,
   wrapWithMono ? true,
   nix-update-script,
 }:
@@ -67,9 +68,9 @@ rustPlatform.buildRustPackage {
 
   nativeBuildInputs = [
     cargo-tauri.hook
+    pkg-config
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    pkg-config
     wrapGAppsHook3
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -78,6 +79,7 @@ rustPlatform.buildRustPackage {
 
   buildInputs = [
     aws-lc
+    zstd
   ]
   ++ (lib.optionals stdenv.hostPlatform.isLinux [
     dbus
