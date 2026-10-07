From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-c: un-vendor libgit2, sqlite and libz, enable __structuredAttrs
Date: Wed, 07 Oct 2026 22:59:02 +0000
Message-ID: <571529.patch.984f515888cd@nixpkgs.nixlore.dev>
In-Reply-To: <571529@nixpkgs.nixlore.dev>
References: <571529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571529/commits/984f515888cdc48a181ef7754f2bf673601af39c
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-c/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-c/package.nix b/pkgs/by-name/ca/cargo-c/package.nix
index 159334080752..695dcc0156da 100644
--- a/pkgs/by-name/ca/cargo-c/package.nix
+++ b/pkgs/by-name/ca/cargo-c/package.nix
@@ -4,6 +4,9 @@
   fetchCrate,
   pkg-config,
   curl,
+  libgit2,
+  libz,
+  sqlite,
   openssl,
   stdenv,
   libiconv,
@@ -18,6 +21,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-c";
   version = "0.10.22";
 
+  __structuredAttrs = true;
+
   src = fetchCrate {
     inherit (finalAttrs) pname;
     version = "${finalAttrs.version}+cargo-${cargoVersion}";
@@ -26,11 +31,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-yeJWZtkgCRB0ipyTslsGcJi9Fi/XoWziuv74exRhAIk=";
 
+  env = {
+    LIBGIT2_NO_VENDOR = 1;
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = 1;
+    LIBZ_SYS_STATIC = 0;
+  };
+
   nativeBuildInputs = [
     pkg-config
     (lib.getDev curl)
   ];
   buildInputs = [
+    libgit2
+    libz
+    sqlite
     openssl
     curl
   ]
