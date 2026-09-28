From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subxt: add update script, version check and structuredAttrs
Date: Mon, 28 Sep 2026 14:00:23 +0000
Message-ID: <567884.patch.551ec7da15f8@nixpkgs.nixlore.dev>
In-Reply-To: <567884@nixpkgs.nixlore.dev>
References: <567884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567884/commits/551ec7da15f8fcd31fe30f4e030404093e279aac
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subxt/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/su/subxt/package.nix b/pkgs/by-name/su/subxt/package.nix
index 5d3177541bcd..c465d02ff8b2 100644
--- a/pkgs/by-name/su/subxt/package.nix
+++ b/pkgs/by-name/su/subxt/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -26,6 +28,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Requires a running substrate node
   doCheck = false;
 
+  __structuredAttrs = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  # subxt exposes its version through a subcommand, not a --version flag
+  versionCheckProgramArg = "version";
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/paritytech/subxt";
     description = "Subxt is a CLI tool for interacting with chains in the Polkadot network";
