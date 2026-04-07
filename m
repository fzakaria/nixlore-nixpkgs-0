From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutterPackages: fix `hostPlatform` rename evaluation warning
Date: Tue, 07 Apr 2026 05:02:05 +0000
Message-ID: <507484.patch.3b4a0798b7c0@nixpkgs.nixlore.dev>
In-Reply-To: <507484@nixpkgs.nixlore.dev>
References: <507484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507484/commits/3b4a0798b7c01d90ef25015e2dbdb47fe2a83fc2
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/scope.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/scope.nix b/pkgs/development/compilers/flutter/scope.nix
index ab7369a5513d..9ef8c0d8359f 100644
--- a/pkgs/development/compilers/flutter/scope.nix
+++ b/pkgs/development/compilers/flutter/scope.nix
@@ -94,7 +94,7 @@ lib.makeScope newScope (
         inherit outputs;
       };
 
-    host-artifacts = self.callPackage ./host-artifacts.nix { };
+    host-artifacts = self.callPackage ./host-artifacts.nix { inherit (stdenv) hostPlatform; };
 
     all-artifacts = self.callPackage ./all-artifacts.nix { };
 
