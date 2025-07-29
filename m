From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] terminal-toys: run versionCheckHook
Date: Tue, 29 Jul 2025 22:33:37 +0000
Message-ID: <429480.patch.96de243e3073@nixpkgs.nixlore.dev>
In-Reply-To: <429480@nixpkgs.nixlore.dev>
References: <429480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429480/commits/96de243e30737c157319e49f562512b69ac053db
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminal-toys/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/te/terminal-toys/package.nix b/pkgs/by-name/te/terminal-toys/package.nix
index a005cfb18fe5..9d93e9802d36 100644
--- a/pkgs/by-name/te/terminal-toys/package.nix
+++ b/pkgs/by-name/te/terminal-toys/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +18,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-hjWPWNwZxJkuoFuEUuf7SOSJ4CEtqwCOV5ZM7CGtvfY=";
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "Screensavers for your terminal";
     homepage = "https://github.com/Seebass22/terminal-toys";
