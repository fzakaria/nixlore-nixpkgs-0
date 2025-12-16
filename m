From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scraper: 0.24.0 -> 0.25.0
Date: Tue, 16 Dec 2025 11:06:53 +0000
Message-ID: <471323.patch.47fddd0a8836@nixpkgs.nixlore.dev>
In-Reply-To: <471323@nixpkgs.nixlore.dev>
References: <471323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471323/commits/47fddd0a883696de88322ab71f1534c9bdde1440
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rust-scraper/scraper/compare/v0.24.0...v0.25.0

Changelog: https://github.com/rust-scraper/scraper/releases/tag/v0.25.0

The version flag is introduced in this version.
---
 pkgs/by-name/sc/scraper/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scraper/package.nix b/pkgs/by-name/sc/scraper/package.nix
index 52e84efd7715..79c41b79aeec 100644
--- a/pkgs/by-name/sc/scraper/package.nix
+++ b/pkgs/by-name/sc/scraper/package.nix
@@ -3,21 +3,22 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scraper";
-  version = "0.24.0";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "rust-scraper";
     repo = "scraper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T4a5eRWapDPctF8Nc2kIlgJGTckqlvt2ujARsNZH06k=";
+    hash = "sha256-SGYusb+8MKz4vXjZZlM+bpmrshmts+FZLjR44DyHYqg=";
   };
 
-  cargoHash = "sha256-0k8tYJbsWRAWn7stsodC8qkzzl3O8AZ1QrQ7i/n2YzY=";
+  cargoHash = "sha256-vbJMOVur2QE0rFo1OJkSsuNzTOzn22ty5Py3gozDEzs=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -25,6 +26,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installManPage scraper/scraper.1
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   passthru = {
     updateScript = nix-update-script { };
   };
