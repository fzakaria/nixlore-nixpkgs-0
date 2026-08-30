From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] swift: 5.10.1 -> 6.2.4
Date: Sun, 30 Aug 2026 03:43:25 +0000
Message-ID: <557896.patch.4fe30679ab6e@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/4fe30679ab6e30e31ab8a7fbe8e045d619c5debe
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.swift.org/blog/announcing-swift-6/
https://www.swift.org/blog/swift-6.1-released/
https://www.swift.org/blog/swift-6.2-released/

Switch the top-level Swift implementation to use the new packaging,
which also upgrades the version from 5.10.1 to 6.2.4.
---
 pkgs/top-level/all-packages.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 62735cba83b1..25139ddc4fcd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4104,11 +4104,12 @@ with pkgs;
 
   swiftPackages = recurseIntoAttrs (callPackage ../development/compilers/swift { });
   swiftPackages_ng = recurseIntoAttrs (callPackage ./swift-packages.nix { });
-  inherit (swiftPackages)
-    swift
-    swiftpm
+  inherit (swiftPackages_ng)
     sourcekit-lsp
+    swift
+    swift-corelibs-libdispatch
     swift-format
+    swiftpm
     swiftpm2nix
     ;
 
@@ -10782,8 +10783,6 @@ with pkgs;
 
   sieveshell = with python3.pkgs; toPythonApplication managesieve;
 
-  swift-corelibs-libdispatch = swiftPackages.Dispatch;
-
   duden = python3Packages.toPythonApplication python3Packages.duden;
 
   yaziPlugins = recurseIntoAttrs (callPackage ../by-name/ya/yazi/plugins { });
