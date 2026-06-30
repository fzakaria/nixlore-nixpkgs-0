From: "Pavel Borzenkov" <pavel@borzenkov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mdterm: add passthru.updateScript
Date: Tue, 30 Jun 2026 12:35:22 +0000
Message-ID: <537036.patch.ebb6df49c46e@nixpkgs.nixlore.dev>
In-Reply-To: <537036@nixpkgs.nixlore.dev>
References: <537036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537036/commits/ebb6df49c46e5efeb3fa9d3b5017a3ef786697df
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdterm/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/md/mdterm/package.nix b/pkgs/by-name/md/mdterm/package.nix
index 69496609ce8b..e4cbcc7a6428 100644
--- a/pkgs/by-name/md/mdterm/package.nix
+++ b/pkgs/by-name/md/mdterm/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,6 +20,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-YUPKUFfbzL/1peXEAX5EDehWq4hFwxJLkP2DBDkY23E=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "A terminal-based Markdown browser";
     homepage = "https://github.com/bahdotsh/mdterm";
