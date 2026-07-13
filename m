From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] codechecker: remove withInfer (not backported)
Date: Mon, 13 Jul 2026 19:16:02 +0000
Message-ID: <541569.patch.1ec7d6fce49e@nixpkgs.nixlore.dev>
In-Reply-To: <541569@nixpkgs.nixlore.dev>
References: <541569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541569/commits/1ec7d6fce49efbaebb94305e3eaf052ae82f90fb
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codechecker/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
index 371c6b048095..aee6bb16d5bc 100644
--- a/pkgs/by-name/co/codechecker/package.nix
+++ b/pkgs/by-name/co/codechecker/package.nix
@@ -7,12 +7,10 @@
   clang-tools,
   cppcheck,
   gcc,
-  infer,
   withClang ? false,
   withClangTools ? false,
   withCppcheck ? false,
   withGcc ? false,
-  withInfer ? false,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "codechecker";
@@ -64,7 +62,6 @@ python3Packages.buildPythonApplication rec {
         ++ lib.optional withClangTools clang-tools
         ++ lib.optional withCppcheck cppcheck
         ++ lib.optional withGcc gcc
-        ++ lib.optional withInfer infer
       )
     }
   '';
