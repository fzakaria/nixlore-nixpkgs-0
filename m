From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/36] rocmPackages.rocgdb: 7.2.4 -> 10.1.0
Date: Wed, 14 Oct 2026 04:44:07 +0000
Message-ID: <573885.patch.66076f0fd49d@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/66076f0fd49d48b8763636879cecb9dfb51d0bb8
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ROCgdb switched to the two-component therock-X.Y tag scheme in 10.x;
derive rev from lib.versions.majorMinor.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 pkgs/development/rocm-modules/rocgdb/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/rocgdb/default.nix b/pkgs/development/rocm-modules/rocgdb/default.nix
index 918f624b673d..66d97d411d41 100644
--- a/pkgs/development/rocm-modules/rocgdb/default.nix
+++ b/pkgs/development/rocm-modules/rocgdb/default.nix
@@ -23,13 +23,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocgdb";
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "ROCgdb";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-oml/HLExnnjh7+axeWPZRWecpwK2BnzVOaGvXYhrxKs=";
+    # ROCgdb switched to the two-component therock-X.Y tag scheme in 10.0.
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
+    hash = "sha256-BenTuntdO+NUgzty0en2b7uaIvugISNU4rqxRG/Ka1w=";
   };
 
   nativeBuildInputs = [
