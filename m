From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/53] fim-rs: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:21 +0000
Message-ID: <598188.patch.6310751bdb94@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/6310751bdb947e307ae6be636fb2ef71f2cdec14
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fim-rs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fi/fim-rs/package.nix b/pkgs/by-name/fi/fim-rs/package.nix
index 5f199511652c..f1f7f508dad3 100644
--- a/pkgs/by-name/fi/fim-rs/package.nix
+++ b/pkgs/by-name/fi/fim-rs/package.nix
@@ -6,6 +6,7 @@
   rustPlatform,
   sqlite,
   zstd,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -44,6 +45,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Relies on /var/lib/fim existing, but /var is not available under nix-build.
   doCheck = false;
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "Host-based file integrity monitoring tool";
     longDescription = ''
