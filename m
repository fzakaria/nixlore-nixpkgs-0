From: "L-Trump" <ltrump@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] easytier: 2.6.4 -> 2.7.0
Date: Sun, 18 Oct 2026 06:20:07 +0000
Message-ID: <575504.patch.fe5d2e5e3466@nixpkgs.nixlore.dev>
In-Reply-To: <575504@nixpkgs.nixlore.dev>
References: <575504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575504/commits/fe5d2e5e34667a9238802a79b438233e21e0de98
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.7.0 does not build with cargo-auditable: `cargo metadata` gets the built
crate's feature list and applies it to every workspace member, while
easytier-core only exposes `smoltcp` through `dep:`. Add the alias back in a
small patch.

https://github.com/rust-secure-code/cargo-auditable/issues/124

Assisted-by: pi 1.3.0 (DeepSeek V4.1 Flash)
---
 pkgs/by-name/ea/easytier/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
index 46318dbbf239..112901f84368 100644
--- a/pkgs/by-name/ea/easytier/package.nix
+++ b/pkgs/by-name/ea/easytier/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   rustPlatform,
   protobuf,
   nixosTests,
@@ -17,16 +18,27 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "easytier";
-  version = "2.6.4";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "EasyTier";
     repo = "EasyTier";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lwqpOVKFm85AiBb7NWLAkjSrWSe5pzF0AuEmmDo+v0k=";
+    hash = "sha256-t/a4V1pMoqr9fVfMGHJUfJPk8VD+mbOxB2Cvb2lsX9Q=";
   };
 
-  cargoHash = "sha256-c+rOjokrL0U63s1CMfy6KlGI7VoSmtxuQjBNDAagSdg=";
+  cargoHash = "sha256-/dVCPkDGgvDEUnCb1EfH2Y0Yn48h4mYuUben0GNwvoo=";
+
+  patches = [
+    # TODO: remove after next release
+    # `dep:` in easytier-core drops the implicit `smoltcp` feature that
+    # cargo-auditable expects; see rust-secure-code/cargo-auditable#124.
+    (fetchpatch2 {
+      name = "expose-smoltcp-feature.patch";
+      url = "https://github.com/EasyTier/EasyTier/commit/3a0acccf46eff19c88d372a4b06749eccc9fa708.patch?full_index=1";
+      hash = "sha256-tV7TtBF8WPmVnVYp7KiaS8Ek48Y/6BmRSICF38Q2ESc=";
+    })
+  ];
 
   nativeBuildInputs = [
     protobuf
