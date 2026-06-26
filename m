From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-auditable: add nix-update-script
Date: Fri, 26 Jun 2026 20:07:03 +0000
Message-ID: <535793.patch.28a915286d2a@nixpkgs.nixlore.dev>
In-Reply-To: <535793@nixpkgs.nixlore.dev>
References: <535793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535793/commits/28a915286d2a4c02904fda70297dbcf2cdad0a3d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5cd317d2dab4c51471a8603f55ad3728eea811e1)
---
 pkgs/by-name/ca/cargo-auditable/builder.nix | 5 ++++-
 pkgs/by-name/ca/cargo-auditable/package.nix | 2 ++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-auditable/builder.nix b/pkgs/by-name/ca/cargo-auditable/builder.nix
index 0fa045556116..da652a61fcad 100644
--- a/pkgs/by-name/ca/cargo-auditable/builder.nix
+++ b/pkgs/by-name/ca/cargo-auditable/builder.nix
@@ -16,6 +16,7 @@ lib.extendMkDerivation {
       auditable ? true,
       hash ? "",
       cargoHash ? "",
+      passthru ? { },
       ...
     }:
     {
@@ -47,7 +48,9 @@ lib.extendMkDerivation {
         installManPage cargo-auditable/cargo-auditable.1
       '';
 
-      passthru.bootstrap = auditable-bootstrap;
+      passthru = passthru // {
+        bootstrap = auditable-bootstrap;
+      };
 
       meta = {
         description = "Tool to make production Rust binaries auditable";
diff --git a/pkgs/by-name/ca/cargo-auditable/package.nix b/pkgs/by-name/ca/cargo-auditable/package.nix
index 371169459144..064df430d374 100644
--- a/pkgs/by-name/ca/cargo-auditable/package.nix
+++ b/pkgs/by-name/ca/cargo-auditable/package.nix
@@ -2,6 +2,7 @@
   buildPackages,
   callPackage,
   makeRustPlatform,
+  nix-update-script,
 }:
 let
   # Need to use the build platform rustc and Cargo so that
@@ -32,4 +33,5 @@ in
 auditableBuilder {
   inherit version hash cargoHash;
   auditable = true;
+  passthru.updateScript = nix-update-script { };
 }
