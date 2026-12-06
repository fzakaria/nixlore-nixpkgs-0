From: "Baptiste Girardeau" <contact@bgirardeau.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agent-browser: 0.41.1 -> 0.45.0
Date: Sun, 06 Dec 2026 09:27:41 +0000
Message-ID: <598260.patch.502e07fa63e3@nixpkgs.nixlore.dev>
In-Reply-To: <598260@nixpkgs.nixlore.dev>
References: <598260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598260/commits/502e07fa63e39b686639762b549ad22a4fe8ecfa
X-GitHub-Login: baptiste0928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vercel-labs/agent-browser/blob/v0.45.0/CHANGELOG.md
---
 pkgs/by-name/ag/agent-browser/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
index 3e5b5a871df0..d4b92b4df5c1 100644
--- a/pkgs/by-name/ag/agent-browser/package.nix
+++ b/pkgs/by-name/ag/agent-browser/package.nix
@@ -19,18 +19,18 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "agent-browser";
-  version = "0.41.1";
+  version = "0.45.0";
 
   src = fetchFromGitHub {
     owner = "vercel-labs";
     repo = "agent-browser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/YPVYdRNhOkW09WF63xhSwELNzv/D1cOvQep5taIlVQ=";
+    hash = "sha256-KS1GdQJS08DVbnzSGN2py28Sgey6E7ohkBPZU4q6rho=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cli";
 
-  cargoHash = "sha256-LSBCYZtGjWmQRE7AXRpxEwyDZySEkRsPdTZbH8JIdzc=";
+  cargoHash = "sha256-suI/aRLanHNLoDip5bm5DHY/PZT9UcRo6LswmmVSJhA=";
 
   # Place the pre-built dashboard where RustEmbed expects it
   postUnpack = ''
@@ -42,7 +42,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # `which_exists` spawns the external `which` binary at runtime to probe
     # for optional tools; pin it to an absolute store path.
     substituteInPlace src/doctor/helpers.rs src/install.rs \
-      src/native/cdp/chrome.rs src/native/cdp/lightpanda.rs --replace-fail \
+      src/native/cdp/chrome.rs src/native/cdp/lightpanda.rs \
+      src/native/webdriver/driver.rs --replace-fail \
       '"which"' '"${lib.getExe which}"'
 
     substituteInPlace src/native/browser.rs src/native/cdp/obscura.rs \
@@ -60,9 +61,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Some tests use a shared state that makes them flaky when run concurrently.
   dontUseCargoParallelTests = true;
 
-  # https://github.com/vercel-labs/agent-browser/blob/v0.39.1/cli/src/install.rs#L401-L411
-  checkFlags = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-    "--skip=install_rejects_an_invalid_explicit_ca_before_network_or_daemon"
+  checkFlags = [
+    # Launches Chrome despite claiming not to, unavailable in the sandbox.
+    "--skip=native::actions::tests::a_rejected_write_with_stripped_credentials_still_reaches_the_replay"
   ];
 
   __darwinAllowLocalNetworking = true;
@@ -95,7 +96,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         inherit pnpm;
         pnpmWorkspaces = [ "dashboard" ];
         fetcherVersion = 4;
-        hash = "sha256-9PXr76pm/3QR25tSxP0uqV462UGraSbhCRigpg2kbww=";
+        hash = "sha256-gSxTBHR2Fcaq/hUSiOMK5W+6+fLw/D2sCRurXEP8ApI=";
       };
 
       pnpmWorkspaces = [ "dashboard" ];
