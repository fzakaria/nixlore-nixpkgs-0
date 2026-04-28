From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] openshadinglanguage: unpin llvm
Date: Tue, 28 Apr 2026 02:10:45 +0000
Message-ID: <514285.patch.b482e627f548@nixpkgs.nixlore.dev>
In-Reply-To: <514285@nixpkgs.nixlore.dev>
References: <514285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514285/commits/b482e627f548e5c3acfb4f2fac18c2f8045c9043
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally pinned in 96e3dd4aa1de9011e9fff57eddb38517a85e71e8 because
the newest LLVM was, at the time, not supported by OSL. Then it was
bumped in 7660fe5ce074bcfb40acc0719fc904f1f5e1fea6 presumably just to
bump, when in fact this pin has likely been unnecessary for some time.
So remove, as it causes dependency conflicts at runtime in downstream
consumers (e.g. Blender).
---
 pkgs/by-name/op/openshadinglanguage/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
index 533eb045fc6d..4be994bbb77e 100644
--- a/pkgs/by-name/op/openshadinglanguage/package.nix
+++ b/pkgs/by-name/op/openshadinglanguage/package.nix
@@ -6,7 +6,7 @@
   flex,
   lib,
   libxml2,
-  llvmPackages_19,
+  llvmPackages,
   openexr,
   openimageio,
   partio,
@@ -20,7 +20,7 @@
 
 let
   boost_static = boost.override { enableStatic = true; };
-  inherit (llvmPackages_19) clang libclang llvm;
+  inherit (llvmPackages) clang libclang llvm;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openshadinglanguage";
