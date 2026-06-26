From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "[Backport staging-nixos-26.05] cargo-auditable: 0.7.2 -> 0.7.5"
Date: Fri, 26 Jun 2026 20:05:47 +0000
Message-ID: <535792.patch.b1a789fa1fe4@nixpkgs.nixlore.dev>
In-Reply-To: <535792@nixpkgs.nixlore.dev>
References: <535792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535792/commits/b1a789fa1fe4e45a773eb218326781acc4e0addd
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-auditable/builder.nix | 7 +------
 pkgs/by-name/ca/cargo-auditable/package.nix | 8 +++-----
 2 files changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-auditable/builder.nix b/pkgs/by-name/ca/cargo-auditable/builder.nix
index da652a61fcad..348ff29ef61a 100644
--- a/pkgs/by-name/ca/cargo-auditable/builder.nix
+++ b/pkgs/by-name/ca/cargo-auditable/builder.nix
@@ -16,14 +16,11 @@ lib.extendMkDerivation {
       auditable ? true,
       hash ? "",
       cargoHash ? "",
-      passthru ? { },
       ...
     }:
     {
       inherit auditable pname;
 
-      __structuredAttrs = true;
-
       src = fetchFromGitHub {
         owner = "rust-secure-code";
         repo = "cargo-auditable";
@@ -48,9 +45,7 @@ lib.extendMkDerivation {
         installManPage cargo-auditable/cargo-auditable.1
       '';
 
-      passthru = passthru // {
-        bootstrap = auditable-bootstrap;
-      };
+      passthru.bootstrap = auditable-bootstrap;
 
       meta = {
         description = "Tool to make production Rust binaries auditable";
diff --git a/pkgs/by-name/ca/cargo-auditable/package.nix b/pkgs/by-name/ca/cargo-auditable/package.nix
index 064df430d374..b74e0abbd515 100644
--- a/pkgs/by-name/ca/cargo-auditable/package.nix
+++ b/pkgs/by-name/ca/cargo-auditable/package.nix
@@ -2,7 +2,6 @@
   buildPackages,
   callPackage,
   makeRustPlatform,
-  nix-update-script,
 }:
 let
   # Need to use the build platform rustc and Cargo so that
@@ -19,9 +18,9 @@ let
     auditable-bootstrap = bootstrap;
   };
 
-  version = "0.7.5";
-  hash = "sha256-0VONJCv/msLcGenItWMLJ7DH79RTD6vsU9gX/nphh1g=";
-  cargoHash = "sha256-/iAYib+xDQSJ8B559/V7b994ErSUGsPSDx64jFF5B6I=";
+  version = "0.7.2";
+  hash = "sha256-hR6PjTOps8JSM7UbfGlCoZmmwtWExVqYwh4lxDiFWdc=";
+  cargoHash = "sha256-JEfnUJ9J6Xak3AOCwQCnu+v+3Wl3QbXX20qVFWB6040=";
 
   # cargo-auditable cannot be built with cargo-auditable until cargo-auditable is built
   bootstrap = auditableBuilder {
@@ -33,5 +32,4 @@ in
 auditableBuilder {
   inherit version hash cargoHash;
   auditable = true;
-  passthru.updateScript = nix-update-script { };
 }
