From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typer: 0-unstable-2023-02-08 -> 0-unstable-2024-05-25
Date: Sat, 27 Dec 2025 22:36:16 +0000
Message-ID: <474654.patch.95bc08e36ffd@nixpkgs.nixlore.dev>
In-Reply-To: <474654@nixpkgs.nixlore.dev>
References: <474654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474654/commits/95bc08e36ffdc3e20f5c9543a66e3247a5979fae
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Angel J <78835633+Iamanaws@users.noreply.github.com>
---
 pkgs/by-name/ty/typer/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typer/package.nix b/pkgs/by-name/ty/typer/package.nix
index d778c9cafb40..a5c1f975d3c4 100644
--- a/pkgs/by-name/ty/typer/package.nix
+++ b/pkgs/by-name/ty/typer/package.nix
@@ -2,17 +2,18 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildGoModule {
   pname = "typer";
-  version = "0-unstable-2023-02-08";
+  version = "0-unstable-2024-05-25";
 
   src = fetchFromGitHub {
     owner = "maaslalani";
     repo = "typer";
-    rev = "02aa80b3be8a6c2c9d08d9a56b3fe784adf00933";
-    hash = "sha256-J3wTqWxHEQz1AAt7DfUmpgc7wmfILBtyHuDrmqN96fI=";
+    rev = "0e674b236154b05f89fb4f5bee20c7269fd71477";
+    hash = "sha256-tldLNSNYhPictiCyplxYxScyimcb5tMR3hdwhdZxrAA=";
   };
 
   vendorHash = "sha256-t4zim6WhqGAf1zHmmbJbpVvQcE/aoNL7ZLdjU7f3rp8=";
@@ -22,6 +23,10 @@ buildGoModule {
     "-w"
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Typing test in your terminal";
     homepage = "https://github.com/maaslalani/typer";
