From: "Pavel Borzenkov" <pavel@borzenkov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdterm: do version check
Date: Tue, 30 Jun 2026 12:35:23 +0000
Message-ID: <537036.patch.9beb65dbfa6a@nixpkgs.nixlore.dev>
In-Reply-To: <537036@nixpkgs.nixlore.dev>
References: <537036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537036/commits/9beb65dbfa6adf87a204ef482f0ce09a4ff1755d
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdterm/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/md/mdterm/package.nix b/pkgs/by-name/md/mdterm/package.nix
index e4cbcc7a6428..2711df296540 100644
--- a/pkgs/by-name/md/mdterm/package.nix
+++ b/pkgs/by-name/md/mdterm/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,6 +23,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   meta = {
     description = "A terminal-based Markdown browser";
     homepage = "https://github.com/bahdotsh/mdterm";
