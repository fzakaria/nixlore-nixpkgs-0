From: "Ryan Whelchel" <rydwhelchel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flow-control: 0.7.0 -> 0.7.2
Date: Sat, 14 Feb 2026 16:14:53 +0000
Message-ID: <490432.patch.32d462c269d3@nixpkgs.nixlore.dev>
In-Reply-To: <490432@nixpkgs.nixlore.dev>
References: <490432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490432/commits/32d462c269d370dd03065269703115dd2491fd10
X-GitHub-Login: rydwhelchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use ReleaseFast to match upstream
---
 pkgs/by-name/fl/flow-control/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flow-control/package.nix b/pkgs/by-name/fl/flow-control/package.nix
index 140ef9992440..3f81ce389255 100644
--- a/pkgs/by-name/fl/flow-control/package.nix
+++ b/pkgs/by-name/fl/flow-control/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flow-control";
-  version = "0.7.0";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "neurocyte";
     repo = "flow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-89tFSZRLJeenKgqT4J0I93rNXLDZ9dDgG4BlGqvXnwE=";
+    hash = "sha256-5+F0DKb4LXtcMXNutUSJuIe7cdBoFUoJhCs8vbm20jg=";
   };
 
   deps = callPackage ./build.zig.zon.nix {
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--system"
     "${finalAttrs.deps}"
     "-Dcpu=baseline"
-    "-Doptimize=ReleaseSafe"
+    "-Doptimize=ReleaseFast"
   ];
 
   env.VERSION = finalAttrs.version;
