From: "jamesarch" <han.shan@live.cn>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_createrepo-rs:_fix_nixpkgs-vet_compliance_=E2=80=94?= =?utf-8?q?_structuredAttrs,_formatting?=
Date: Wed, 27 May 2026 09:43:54 +0000
Message-ID: <524765.patch.94de11fe5ffa@nixpkgs.nixlore.dev>
In-Reply-To: <524765@nixpkgs.nixlore.dev>
References: <524765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524765/commits/94de11fe5ffae73bdd3d519925164bcaf455d2cd
X-GitHub-Login: jamesarch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add __structuredAttrs = true; fix treefmt formatting (multi-line args,
maintainers = [ ];).
---
 pkgs/by-name/cr/createrepo-rs/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/createrepo-rs/package.nix b/pkgs/by-name/cr/createrepo-rs/package.nix
index 8f31cca59bf1..301eec7ae782 100644
--- a/pkgs/by-name/cr/createrepo-rs/package.nix
+++ b/pkgs/by-name/cr/createrepo-rs/package.nix
@@ -1,4 +1,8 @@
-{ lib, rustPlatform, fetchFromGitHub }:
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "createrepo-rs";
@@ -13,13 +17,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-70KuriwRVWSRKpGMYF5kY0e1PA4lL7YSU5j8p7ojdgA=";
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Pure Rust RPM repository metadata generator — dnf/yum-compatible, zero FFI";
     homepage = "https://github.com/jamesarch/createrepo_rs";
     changelog = "https://github.com/jamesarch/createrepo_rs/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
     mainProgram = "createrepo_rs";
-    maintainers = with lib.maintainers; [ ];
+    maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
