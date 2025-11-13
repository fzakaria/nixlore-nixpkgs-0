From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-ci-broker: 0.21.0 -> 0.22.0
Date: Thu, 13 Nov 2025 13:56:32 +0000
Message-ID: <461254.patch.1dbdd4782765@nixpkgs.nixlore.dev>
In-Reply-To: <461254@nixpkgs.nixlore.dev>
References: <461254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461254/commits/1dbdd47827657528a226f67acd28e14e4b9e7603
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:zwTxygwuz5LDGBq255RA2CbNGrz8/tree/NEWS.md
(cherry picked from commit 910abb155579ca9ed5b5be40f3617fee6547c2c0)
---
 pkgs/by-name/ra/radicle-ci-broker/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-ci-broker/package.nix b/pkgs/by-name/ra/radicle-ci-broker/package.nix
index 7f34ec7c1789..674ceae40f6d 100644
--- a/pkgs/by-name/ra/radicle-ci-broker/package.nix
+++ b/pkgs/by-name/ra/radicle-ci-broker/package.nix
@@ -13,14 +13,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-ci-broker";
-  version = "0.21.0";
+  version = "0.22.0";
 
   src = fetchFromRadicle {
     seed = "seed.radicle.xyz";
     repo = "zwTxygwuz5LDGBq255RA2CbNGrz8";
     node = "z6MkgEMYod7Hxfy9qCvDv5hYHkZ4ciWmLFgfvm3Wn1b2w2FV";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c0Qo6dnR9rP4mLXODkNZp+AnhKS0tqJeh1KgzfHBRV4=";
+    hash = "sha256-ylgOnDQRjQrG9Dngo/N6nGOnNcKgFtN9hT96yryHn0I=";
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse --short HEAD > $out/.git_head
@@ -28,11 +28,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  cargoHash = "sha256-9MkZh1hlHgLC9rGmLx5ehtLtZfhXsCqrJrCJNr1edBU=";
+  cargoHash = "sha256-Ykf8vk/5KcZcudbKkU/Ht4gPtmG45b60IorKL90RjAA=";
 
   postPatch = ''
     substituteInPlace build.rs \
       --replace-fail "let hash = " "let hash = \"$(<$src/.git_head)\"; "
+
+    substituteInPlace ci-broker.md \
+      --replace-fail 'PATH: /bin' "" \
+      --replace-fail '"PATH": "/bin"' ""
   '';
 
   preCheck = ''
@@ -46,12 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     radicle-node
   ];
 
-  checkFlags = [
-    "--skip=acceptance_criteria_for_upgrades"
-    "--skip=logs_adapter_stderr_output"
-    "--skip=process_queued_events"
-    "--skip=runs_adapter_with_configuration"
-  ];
+  checkFlags = [ "--skip=acceptance_criteria_for_upgrades" ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/cib";
