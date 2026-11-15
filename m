From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] release.nix: remove unsused refs
Date: Sun, 15 Nov 2026 12:19:48 +0000
Message-ID: <588573.patch.73d391e45168@nixpkgs.nixlore.dev>
In-Reply-To: <588573@nixpkgs.nixlore.dev>
References: <588573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588573/commits/73d391e45168bed636a84165ec3baa26fa0a0c7f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 5f3ddd794623..b6fb991a77ab 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -79,20 +79,16 @@ let
   inherit (release-lib.lib)
     collect
     concatLists
-    elem
     filter
     genAttrs
     hasInfix
     hasSuffix
     id
     isDerivation
-    optionals
     ;
 
   inherit (release-lib.lib.attrsets) unionOfDisjoint;
 
-  supportDarwin = elem "aarch64-darwin" supportedSystems;
-
   onSupported = x: map (system: x.${system}) supportedSystems;
   onSupportedLinux = x: map (system: x.${system}) (filter (hasSuffix "-linux") supportedSystems);
   onSupportedDarwin = x: map (system: x.${system}) (filter (hasSuffix "-darwin") supportedSystems);
