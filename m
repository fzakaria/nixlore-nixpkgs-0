From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-preflight: un-vendor libgit2 and libz, enable __structuredAttrs
Date: Wed, 07 Oct 2026 23:20:24 +0000
Message-ID: <571535.patch.bd45ee13c8de@nixpkgs.nixlore.dev>
In-Reply-To: <571535@nixpkgs.nixlore.dev>
References: <571535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571535/commits/bd45ee13c8deb64644270cf316245094c151c6c7
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-preflight/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-preflight/package.nix b/pkgs/by-name/ca/cargo-preflight/package.nix
index db61725e9fc7..4b4d8b000071 100644
--- a/pkgs/by-name/ca/cargo-preflight/package.nix
+++ b/pkgs/by-name/ca/cargo-preflight/package.nix
@@ -4,6 +4,8 @@
   rustPlatform,
   nix-update-script,
   pkg-config,
+  libgit2,
+  libz,
   openssl,
 }:
 
@@ -11,6 +13,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-preflight";
   version = "0.5.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "supinie";
     repo = "cargo-preflight";
@@ -20,9 +24,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-q/JbaFr1ISe0OiKeGBQQlZ2TaMTJkLABilibcp98svM=";
 
+  env = {
+    LIBGIT2_NO_VENDOR = 1;
+    LIBZ_SYS_STATIC = 0;
+  };
+
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    libgit2
+    libz
+    openssl
+  ];
 
   passthru.updateScript = nix-update-script { };
 
