From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/26] mathematica: unpin LLVM
Date: Mon, 18 Aug 2025 05:48:05 +0000
Message-ID: <434642.patch.0306ae73d305@nixpkgs.nixlore.dev>
In-Reply-To: <434642@nixpkgs.nixlore.dev>
References: <434642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434642/commits/0306ae73d30586ab53d55b74a373ad5b3d7fe245
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was already bumped from LLVM 12 in
<https://github.com/NixOS/nixpkgs/pull/379273> with 13 seemingly
being an arbitrary choice, so… optimistically let’s just unpin
it entirely?
---
 pkgs/applications/science/math/mathematica/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
index d12763cae73e..9f335c07e569 100644
--- a/pkgs/applications/science/math/mathematica/generic.nix
+++ b/pkgs/applications/science/math/mathematica/generic.nix
@@ -32,7 +32,7 @@
   libuuid,
   libxkbcommon,
   libxml2,
-  llvmPackages_13,
+  llvmPackages,
   matio,
   mpfr,
   ncurses,
@@ -102,7 +102,7 @@ stdenv.mkDerivation {
     libuuid
     libxkbcommon
     libxml2
-    llvmPackages_13.libllvm.lib
+    llvmPackages.libllvm.lib
     matio
     mpfr
     ncurses
