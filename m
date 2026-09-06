From: "Baptiste Girardeau" <contact@bgirardeau.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agent-browser: 0.27.0 -> 0.36.0
Date: Sun, 06 Sep 2026 16:17:04 +0000
Message-ID: <560593.patch.ebb6cf7cc3b3@nixpkgs.nixlore.dev>
In-Reply-To: <560593@nixpkgs.nixlore.dev>
References: <560593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560593/commits/ebb6cf7cc3b3e488aace27fef6fbda637fdeb726
X-GitHub-Login: baptiste0928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agent-browser/package.nix | 24 +++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
index 443788e686b5..1139ba7cee8e 100644
--- a/pkgs/by-name/ag/agent-browser/package.nix
+++ b/pkgs/by-name/ag/agent-browser/package.nix
@@ -5,7 +5,7 @@
   fetchPnpmDeps,
   rustPlatform,
   nodejs,
-  pnpm_10,
+  pnpm_11,
   pnpmConfigHook,
   geist-font,
   nix-update-script,
@@ -14,15 +14,15 @@
 }:
 
 let
-  pnpm = pnpm_10;
+  pnpm = pnpm_11;
 
-  version = "0.27.0";
+  version = "0.36.0";
 
   src = fetchFromGitHub {
     owner = "vercel-labs";
     repo = "agent-browser";
     tag = "v${version}";
-    hash = "sha256-c+AJAXMX88t+zzFsEAtFJDjDY5EbhmEyMRGFL4t63nE=";
+    hash = "sha256-HzX1M1Gdd9N0iYxiEGuWrV3fc7yNevGiOvc/0csttZA=";
   };
 
   # The Rust CLI embeds the dashboard UI via RustEmbed at compile time.
@@ -43,8 +43,8 @@ let
       pname = "agent-browser-dashboard";
       inherit version src pnpm;
       pnpmWorkspaces = [ "dashboard" ];
-      fetcherVersion = 3;
-      hash = "sha256-ldxmXpejqVN/xuWcdLYMwNPc1VZ1rdNwRrumy8Is3N4=";
+      fetcherVersion = 4;
+      hash = "sha256-AEWwJtzmAUspGwFrMqoCvUfefPg2aTvMilBfJPSF9jA=";
     };
 
     pnpmWorkspaces = [ "dashboard" ];
@@ -83,7 +83,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/cli";
 
-  cargoHash = "sha256-2u7yokHCxIVq16370Mg+n5kf03yUDYJmctFxN1fnaAA=";
+  cargoHash = "sha256-6xphNOYi+tJvFlprY8DCVw1XzVFapqFQfeIy0w2pyCs=";
 
   # Place the pre-built dashboard where RustEmbed expects it
   postUnpack = ''
@@ -94,7 +94,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # `which_exists` spawns the external `which` binary at runtime to probe
   # for optional tools; pin it to an absolute store path.
   postPatch = ''
-    substituteInPlace src/doctor/helpers.rs src/install.rs --replace-fail \
+    substituteInPlace src/doctor/helpers.rs src/install.rs \
+      src/native/cdp/chrome.rs src/native/cdp/lightpanda.rs --replace-fail \
       '"which"' '"${lib.getExe which}"'
   '';
 
@@ -102,6 +103,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  # Flaky test: reads the AGENT_BROWSER_CDP env variable without using the
+  # shared test lock.
+  checkFlags = [
+    "--skip"
+    "native::actions::tests::test_execute_unknown_command"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   # The `skills` subcommand looks for `skills/` and `skill-data/` next to
