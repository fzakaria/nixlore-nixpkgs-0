From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kata-runtime: drop redundant comments
Date: Sun, 20 Sep 2026 16:09:26 +0000
Message-ID: <565277.patch.c9e3f1b61399@nixpkgs.nixlore.dev>
In-Reply-To: <565277@nixpkgs.nixlore.dev>
References: <565277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565277/commits/c9e3f1b613991eb00ed59fc3be995d19924cc3c2
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kata-runtime/kata-images.nix | 4 ----
 pkgs/by-name/ka/kata-runtime/package.nix     | 5 -----
 2 files changed, 9 deletions(-)

diff --git a/pkgs/by-name/ka/kata-runtime/kata-images.nix b/pkgs/by-name/ka/kata-runtime/kata-images.nix
index 15f09b7c4edb..70a02f5140ea 100644
--- a/pkgs/by-name/ka/kata-runtime/kata-images.nix
+++ b/pkgs/by-name/ka/kata-runtime/kata-images.nix
@@ -7,10 +7,6 @@
 }:
 
 let
-  # Each entry maps a supported system to the release asset suffix for that
-  # architecture. The assets are architecture-specific, but every derivation
-  # below is instantiated with the host stdenv - only the URL and hash differ.
-  # That way a single `nix-update` run on any builder can refresh all of them.
   images = {
     x86_64-linux = {
       suffix = "amd64";
diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
index 1fe8c0d3c6c0..04498d216120 100644
--- a/pkgs/by-name/ka/kata-runtime/package.nix
+++ b/pkgs/by-name/ka/kata-runtime/package.nix
@@ -79,11 +79,6 @@ buildGoModule rec {
 
   passthru = {
     inherit kata-images;
-
-    # The kata-images hashes live in a separate file that the generic
-    # rewriters do not touch. Expose every architecture variant as a
-    # subpackage so a single `nix-update --subpackage` run refreshes all of
-    # them, regardless of the builder's architecture.
     kata-images-aarch64-linux = kata-images-all.aarch64-linux;
     kata-images-x86_64-linux = kata-images-all.x86_64-linux;
     updateScript = nix-update-script {
