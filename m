From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-desktop: fix build on darwin
Date: Mon, 02 Mar 2026 16:48:58 +0000
Message-ID: <495889.patch.e7649c39cf09@nixpkgs.nixlore.dev>
In-Reply-To: <495889@nixpkgs.nixlore.dev>
References: <495889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495889/commits/e7649c39cf09910bedbb5b861b516f3a41cedaca
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-desktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index c97b2c2a3e5d..68e5ad476bad 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   fetchFromGitHub,
   cargo-tauri,
   fetchFromRadicle,
@@ -83,6 +84,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gtk3
     libsoup_3
     openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     webkitgtk_4_1
   ];
 
