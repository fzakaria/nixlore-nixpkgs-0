From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aerc: make `patchShebangs` detect Bash
Date: Thu, 30 Oct 2025 13:18:57 +0000
Message-ID: <456991.patch.8f5fff31d8fb@nixpkgs.nixlore.dev>
In-Reply-To: <456991@nixpkgs.nixlore.dev>
References: <456991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456991/commits/8f5fff31d8fbfa796a23412b7c60274b23672f02
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shell-based `html` filter's shebang wasn't patched

(cherry picked from commit da233ea5104284033dd9805688dbd6f5165b92cd)
---
 pkgs/by-name/ae/aerc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ae/aerc/package.nix b/pkgs/by-name/ae/aerc/package.nix
index 00158486e02e..eece15445074 100644
--- a/pkgs/by-name/ae/aerc/package.nix
+++ b/pkgs/by-name/ae/aerc/package.nix
@@ -11,6 +11,7 @@
   dante,
   gawk,
   versionCheckHook,
+  bashNonInteractive,
   nix-update-script,
 }:
 
@@ -52,6 +53,7 @@ buildGoModule (finalAttrs: {
   buildInputs = [
     python3Packages.python
     gawk
+    bashNonInteractive
   ]
   ++ lib.optional withNotmuch notmuch;
 
