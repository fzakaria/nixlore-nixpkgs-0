From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terminal-toys: run nix-update-script
Date: Tue, 29 Jul 2025 22:33:38 +0000
Message-ID: <429480.patch.80a0c113b2c0@nixpkgs.nixlore.dev>
In-Reply-To: <429480@nixpkgs.nixlore.dev>
References: <429480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429480/commits/80a0c113b2c066cc9f79b7f1c9fdd7ce7caf6ae1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminal-toys/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/te/terminal-toys/package.nix b/pkgs/by-name/te/terminal-toys/package.nix
index 9d93e9802d36..56594e17941d 100644
--- a/pkgs/by-name/te/terminal-toys/package.nix
+++ b/pkgs/by-name/te/terminal-toys/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -21,6 +22,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Screensavers for your terminal";
     homepage = "https://github.com/Seebass22/terminal-toys";
