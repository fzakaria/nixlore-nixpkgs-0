From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdcat: add updateScript
Date: Mon, 19 Oct 2026 11:56:28 +0000
Message-ID: <575973.patch.4a45f868bdf7@nixpkgs.nixlore.dev>
In-Reply-To: <575973@nixpkgs.nixlore.dev>
References: <575973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575973/commits/4a45f868bdf7d4ac94eb39b263d0123f4096bd0d
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdcat/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/md/mdcat/package.nix b/pkgs/by-name/md/mdcat/package.nix
index 8630cdea96ba..89cfe2c583d5 100644
--- a/pkgs/by-name/md/mdcat/package.nix
+++ b/pkgs/by-name/md/mdcat/package.nix
@@ -11,6 +11,7 @@
   makeWrapper,
   fzf,
   less,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -62,6 +63,13 @@ rustPlatform.buildRustPackage rec {
     done
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "mdcat-(.*)"
+    ];
+  };
+
   meta = {
     description = "cat for markdown";
     homepage = "https://github.com/BIRSAx2/mdcat";
