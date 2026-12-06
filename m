From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] stalwart-migrate: 1.0.9 -> 1.1.0
Date: Sun, 06 Dec 2026 17:29:15 +0000
Message-ID: <598381.patch.79e8a1e23f71@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/79e8a1e23f71e02cff796a41e176a697615445b1
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/stalwart-migrate/compare/v1.0.9...v1.1.0
* changelog: https://github.com/stalwartlabs/stalwart-migrate/releases/tag/v1.1.0
* ignore flaky test, `write_slots_bound_the_account_split`
---
 pkgs/by-name/st/stalwart-migrate/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-migrate/package.nix b/pkgs/by-name/st/stalwart-migrate/package.nix
index d2c6e8c8295b..365f0e6c68db 100644
--- a/pkgs/by-name/st/stalwart-migrate/package.nix
+++ b/pkgs/by-name/st/stalwart-migrate/package.nix
@@ -19,16 +19,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart-migrate" + lib.optionalString withEnterprise "-${variant}";
-  version = "1.0.9";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "stalwart-migrate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gw0P3WbqCih7Vp/4jr19bJ/5N5lZHERZJsuRM6xiuus=";
+    hash = "sha256-T2i50ExWmafbBa5yHbH1B3kX7ijsDmqtJfTt2JumTt0=";
   };
 
-  cargoHash = "sha256-VKbl7EoOQHk6OszygKW+vnuPOzjNVh9A5F3BO7k6Jfg=";
+  cargoHash = "sha256-ri8RSBoS3fYHJ5cGdfUQMjUf7PXYJz+/NThpEjsA/rY=";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -73,6 +73,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoTestFlags = finalAttrs.cargoBuildFlags;
 
+  checkFlags = map (test: "--skip=${test}") [
+    # flaky test, may fail due to:
+    #  thread 'write_slots_bound_the_account_split' (348591) panicked at crates/migrate/tests/orchestrator.rs:1620:5:
+    #  peak 1
+    "write_slots_bound_the_account_split"
+  ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
