From: =?utf-8?q?Thomas_M=C3=BChlbacher?= <tmuehlbacher@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apt: 3.3.5 -> 3.3.7
Date: Sat, 07 Nov 2026 14:40:08 +0000
Message-ID: <584518.patch.25ecacc45414@nixpkgs.nixlore.dev>
In-Reply-To: <584518@nixpkgs.nixlore.dev>
References: <584518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584518/commits/25ecacc4541492215699c757bbfc22f93cdc5755
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-109518
---
 pkgs/by-name/ap/apt/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apt/package.nix b/pkgs/by-name/ap/apt/package.nix
index aaf0ae2f52ee..9904ee448ba4 100644
--- a/pkgs/by-name/ap/apt/package.nix
+++ b/pkgs/by-name/ap/apt/package.nix
@@ -32,14 +32,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "apt";
-  version = "3.3.5";
+  version = "3.3.7";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "apt-team";
     repo = "apt";
     rev = finalAttrs.version;
-    hash = "sha256-LUU9U6ahbsL3P8KqatgUQGfO9xVkoXzyE9Qn+Ny3JyA=";
+    hash = "sha256-F6XXAhbNZGjwLDPdpK1bLQPu6+giCarCJv0FkxXf28o=";
   };
 
   # cycle detection; lib can't be split
@@ -93,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "DROOT_GROUP" "root")
     (lib.cmakeBool "USE_NLS" withNLS)
     (lib.cmakeBool "WITH_DOC" withDocs)
+    (lib.cmakeBool "WITH_HEGEL_TESTS" false) # haskellPackages.hegel is broken as of writing
   ];
 
   passthru.updateScript = nix-update-script { };
