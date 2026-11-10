From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] porxie: fix build with system zstd
Date: Tue, 10 Nov 2026 20:01:39 +0000
Message-ID: <586351.patch.332336d80b3a@nixpkgs.nixlore.dev>
In-Reply-To: <586351@nixpkgs.nixlore.dev>
References: <586351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586351/commits/332336d80b3a7b1a0deb750efd0587f5e0433963
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/porxie/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/porxie/package.nix b/pkgs/by-name/po/porxie/package.nix
index d65058ba18bf..09b56139aad6 100644
--- a/pkgs/by-name/po/porxie/package.nix
+++ b/pkgs/by-name/po/porxie/package.nix
@@ -6,6 +6,8 @@
   stdenvNoCC,
   nix-update-script,
   rust-jemalloc-sys,
+  pkg-config,
+  zstd,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
@@ -21,7 +23,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
   cargoHash = "sha256-cixgj/kInHafBsy5Idk96tAxmiRkZRajc4DGy6QAjB4=";
 
-  buildInputs = [ rust-jemalloc-sys ];
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    rust-jemalloc-sys
+    zstd
+  ];
 
   checkFlags = [
     # Requires network access.
