From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librespeed-cli: no longer broken on darwin
Date: Sun, 22 Mar 2026 02:19:12 +0000
Message-ID: <502090.patch.09b536d6ad8e@nixpkgs.nixlore.dev>
In-Reply-To: <502090@nixpkgs.nixlore.dev>
References: <502090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502090/commits/09b536d6ad8e48de21e836a85e42bf6fa470ff43
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested on aarch64-darwin and it compiled and seemed to run fine.
---
 pkgs/by-name/li/librespeed-cli/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/librespeed-cli/package.nix b/pkgs/by-name/li/librespeed-cli/package.nix
index 3b914218fc9c..051704a891fa 100644
--- a/pkgs/by-name/li/librespeed-cli/package.nix
+++ b/pkgs/by-name/li/librespeed-cli/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   fetchFromGitHub,
 }:
@@ -32,6 +31,5 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "librespeed-cli";
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
