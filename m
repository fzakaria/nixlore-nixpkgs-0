From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] polarity: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 14:10:27 +0000
Message-ID: <584958.patch.ba72ae876b1a@nixpkgs.nixlore.dev>
In-Reply-To: <584958@nixpkgs.nixlore.dev>
References: <584958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584958/commits/ba72ae876b1abe752631bbc1765d1aac892e9325
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/po/polarity/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/po/polarity/package.nix b/pkgs/by-name/po/polarity/package.nix
index fa2cf2acba6d..d33cbb55cb54 100644
--- a/pkgs/by-name/po/polarity/package.nix
+++ b/pkgs/by-name/po/polarity/package.nix
@@ -2,6 +2,8 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  pkg-config,
+  oniguruma,
   nix-update-script,
 }:
 
@@ -9,6 +11,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "polarity";
   version = "0-unstable-2026-08-10";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "polarity-lang";
     repo = "polarity";
@@ -18,6 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-7vBLZwUpZ/LQ4MO1JZhpErFvh5EQyS+7IN1U5wyAP/E=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ oniguruma ];
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version=branch"
