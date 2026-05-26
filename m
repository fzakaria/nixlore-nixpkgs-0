From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pid1: 0.1.3 -> 0.1.6
Date: Tue, 26 May 2026 07:55:14 +0000
Message-ID: <524356.patch.d90af5fb0a2c@nixpkgs.nixlore.dev>
In-Reply-To: <524356@nixpkgs.nixlore.dev>
References: <524356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524356/commits/d90af5fb0a2c853e44f6b2cd42be6f59431c4100
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/fpco/pid1-rs/compare/v0.1.3...v0.1.6
changelog: https://github.com/fpco/pid1-rs/blob/v0.1.6/CHANGELOG.md
---
 pkgs/by-name/pi/pid1/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/pid1/package.nix b/pkgs/by-name/pi/pid1/package.nix
index 129884cd60ce..330cd6520ca7 100644
--- a/pkgs/by-name/pi/pid1/package.nix
+++ b/pkgs/by-name/pi/pid1/package.nix
@@ -6,20 +6,26 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pid1";
-  version = "0.1.3";
+  version = "0.1.6";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "fpco";
     repo = "pid1-rs";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-2dnQj3AQxedyq1YvHKt+lVXNEtuB5sMRSCqX9YeifzI=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-edxDCVEVg4s2RF3wjiUjQ4wfusFM3COUTl5nsCH4ScE=";
   };
 
-  cargoHash = "sha256-ldHtmbLoSFVxb0B3Oj21UOFNSXwu8xAPhpE8jBqOwr4=";
+  cargoHash = "sha256-mXZszLmIOEq3ZL6cJhrhBCi0bHNgbKG6gr6Rf4iFvEM=";
+
+  # all tests require docker env
+  doCheck = false;
 
   meta = {
     description = "Signal handling and zombie reaping for PID1 process";
     homepage = "https://github.com/fpco/pid1-rs";
+    changelog = "https://github.com/fpco/pid1-rs/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ psibi ];
     mainProgram = "pid1";
