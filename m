From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agent-browser: 0.38.2 -> 0.39.1
Date: Sat, 17 Oct 2026 02:11:56 +0000
Message-ID: <575085.patch.97b857f46236@nixpkgs.nixlore.dev>
In-Reply-To: <575085@nixpkgs.nixlore.dev>
References: <575085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575085/commits/97b857f4623696118ba6be05f5f286a5076ace2a
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ag/agent-browser/package.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
index f0294a2a4caf..587ebcdc09a2 100644
--- a/pkgs/by-name/ag/agent-browser/package.nix
+++ b/pkgs/by-name/ag/agent-browser/package.nix
@@ -7,6 +7,7 @@
   nodejs,
   pnpm_11,
   pnpmConfigHook,
+  coreutils,
   geist-font,
   nix-update-script,
   which,
@@ -17,18 +18,18 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "agent-browser";
-  version = "0.38.2";
+  version = "0.39.1";
 
   src = fetchFromGitHub {
     owner = "vercel-labs";
     repo = "agent-browser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PNIQvTMYqcu8hS1TOiXJtVEYTmFJdRv1nu0T5nG3MlE=";
+    hash = "sha256-WIg6WAnk3728NrZVh8JYtu2iRoHi8lYT2e5CDgOg2Sc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cli";
 
-  cargoHash = "sha256-RaIiFKYBt00kqodNoz3NlC7qnko+buvYB7w7mB1cHI8=";
+  cargoHash = "sha256-f+7fTDs/irnf/6jCmSlSKaIaVAuqmTvjhW/vBT5gBKM=";
 
   # Place the pre-built dashboard where RustEmbed expects it
   postUnpack = ''
@@ -36,12 +37,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp -r ${finalAttrs.passthru.dashboard} source/packages/dashboard/out
   '';
 
-  # `which_exists` spawns the external `which` binary at runtime to probe
-  # for optional tools; pin it to an absolute store path.
   postPatch = ''
+    # `which_exists` spawns the external `which` binary at runtime to probe
+    # for optional tools; pin it to an absolute store path.
     substituteInPlace src/doctor/helpers.rs src/install.rs \
       src/native/cdp/chrome.rs src/native/cdp/lightpanda.rs --replace-fail \
       '"which"' '"${lib.getExe which}"'
+
+    substituteInPlace src/native/browser.rs src/native/cdp/obscura.rs \
+      --replace-fail '"/bin/sleep"' '"${lib.getExe' coreutils "sleep"}"'
+    substituteInPlace src/native/e2e_tests.rs \
+      --replace-fail '"/bin/false"' '"${lib.getExe' coreutils "false"}"'
   '';
 
   nativeCheckInputs = [
@@ -51,6 +57,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Some tests use a shared state that makes them flaky when run concurrently.
   dontUseCargoParallelTests = true;
 
+  # https://github.com/vercel-labs/agent-browser/blob/v0.39.1/cli/src/install.rs#L401-L411
+  checkFlags = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    "--skip=install_rejects_an_invalid_explicit_ca_before_network_or_daemon"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   # The `skills` subcommand looks for `skills/` and `skill-data/` next to
@@ -81,7 +92,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         inherit pnpm;
         pnpmWorkspaces = [ "dashboard" ];
         fetcherVersion = 4;
-        hash = "sha256-X9kDzM6/LqBMMHhR9KEw+M2xH3yUJu2y4o26WLjNdAE=";
+        hash = "sha256-iaZzDTeRzz3NocNNypzsHfJthyhVT2EA7wNnu4kbY30=";
       };
 
       pnpmWorkspaces = [ "dashboard" ];
