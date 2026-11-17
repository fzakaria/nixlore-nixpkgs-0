From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clavy: fix build with system libgit2
Date: Tue, 17 Nov 2026 11:55:19 +0000
Message-ID: <589483.patch.dc7db70d3325@nixpkgs.nixlore.dev>
In-Reply-To: <589483@nixpkgs.nixlore.dev>
References: <589483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589483/commits/dc7db70d33256b74a0af70bb9167e7b72b4be3c3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/cl/clavy/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cl/clavy/package.nix b/pkgs/by-name/cl/clavy/package.nix
index 6ce51f68946a..5f7872abc6b9 100644
--- a/pkgs/by-name/cl/clavy/package.nix
+++ b/pkgs/by-name/cl/clavy/package.nix
@@ -3,6 +3,8 @@
   fetchFromGitHub,
   rustPlatform,
   git,
+  libgit2,
+  pkg-config,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,8 +24,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     git # Git2 support
+    pkg-config
   ];
 
+  buildInputs = [ libgit2 ];
+
   meta = {
     description = "Input source switching daemon for macOS";
     longDescription = ''
