From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-pgrx: use versionCheckHook
Date: Sat, 30 May 2026 17:50:07 +0000
Message-ID: <526051.patch.61cc899a5433@nixpkgs.nixlore.dev>
In-Reply-To: <526051@nixpkgs.nixlore.dev>
References: <526051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526051/commits/61cc899a54335fc162cca2d4a140cd375443ab75
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-pgrx/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/generic.nix b/pkgs/development/tools/rust/cargo-pgrx/generic.nix
index 6f3c6c9b0254..81bdec473d0d 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/generic.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/generic.nix
@@ -4,6 +4,7 @@
   fetchCrate,
   pkg-config,
   openssl,
+  versionCheckHook,
 }:
 
 lib.extendMkDerivation {
@@ -53,6 +54,9 @@ lib.extendMkDerivation {
         "--skip=command::schema::tests::test_parse_managed_postmasters"
       ];
 
+      nativeInstallCheckInputs = [ versionCheckHook ];
+      doInstallCheck = true;
+
       meta = {
         description = "Build Postgres Extensions with Rust";
         homepage = "https://github.com/pgcentralfoundation/pgrx";
