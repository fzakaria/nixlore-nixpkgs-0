From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chess-tui: 2.8.0 -> 2.9.0
Date: Thu, 19 Nov 2026 22:53:37 +0000
Message-ID: <590647.patch.6aa64153bc9a@nixpkgs.nixlore.dev>
In-Reply-To: <590647@nixpkgs.nixlore.dev>
References: <590647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590647/commits/6aa64153bc9a507481c91697df0e8cad8e45df8a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ch/chess-tui/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ch/chess-tui/package.nix b/pkgs/by-name/ch/chess-tui/package.nix
index 6723507f92d8..f195e51cd964 100644
--- a/pkgs/by-name/ch/chess-tui/package.nix
+++ b/pkgs/by-name/ch/chess-tui/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  aws-lc,
   openssl,
   pkg-config,
   alsa-lib,
@@ -11,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "chess-tui";
-  version = "2.8.0";
+  version = "2.9.0";
 
   __structuredAttrs = true;
 
@@ -19,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "thomas-mauran";
     repo = "chess-tui";
     tag = finalAttrs.version;
-    hash = "sha256-KHFWg51m6duUGx4eo28OST5+s16WHI7y0Fbw++nOwVE=";
+    hash = "sha256-/D6eujVIxjEakmpj9IKfNFUxQ3p0ZBC27o9gQaj7h1M=";
   };
 
-  cargoHash = "sha256-xAOYxfk8SrTIKtc2l7sLINfOOg4P2vsrp2x0Fh7rqCg=";
+  cargoHash = "sha256-2iPeVskEaW1G7m1OAHc0ow3qPyjvI7s9JGc9gBibmDA=";
 
   checkFlags = [
     # assertion failed: result.is_ok()
@@ -30,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
   ]
   # alsa-lib is required for the alsa-sys. alsa-lib does not compile on darwin
@@ -49,7 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ByteSudoer
       kybe236
     ];
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Plus;
     mainProgram = "chess-tui";
   };
 })
