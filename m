From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "flutterPackages: fix `hostPlatform` rename evaluation warning"
Date: Sun, 12 Apr 2026 11:00:27 +0000
Message-ID: <509235.patch.6f26437428dd@nixpkgs.nixlore.dev>
In-Reply-To: <509235@nixpkgs.nixlore.dev>
References: <509235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509235/commits/6f26437428ddd0528a90dc8b30db5c01e77b6284
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3b4a0798b7c01d90ef25015e2dbdb47fe2a83fc2.
---
 pkgs/development/compilers/flutter/scope.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/scope.nix b/pkgs/development/compilers/flutter/scope.nix
index 9ef8c0d8359f..ab7369a5513d 100644
--- a/pkgs/development/compilers/flutter/scope.nix
+++ b/pkgs/development/compilers/flutter/scope.nix
@@ -94,7 +94,7 @@ lib.makeScope newScope (
         inherit outputs;
       };
 
-    host-artifacts = self.callPackage ./host-artifacts.nix { inherit (stdenv) hostPlatform; };
+    host-artifacts = self.callPackage ./host-artifacts.nix { };
 
     all-artifacts = self.callPackage ./all-artifacts.nix { };
 
