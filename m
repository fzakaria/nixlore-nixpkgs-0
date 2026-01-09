From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libamplsolver: fix build on non-trapping FP architectures
Date: Fri, 09 Jan 2026 02:02:11 +0000
Message-ID: <478259.patch.17e7bfbfa331@nixpkgs.nixlore.dev>
In-Reply-To: <478259@nixpkgs.nixlore.dev>
References: <478259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478259/commits/17e7bfbfa331201a00d65b5fc5736356e80dc7ec
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libamplsolver/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libamplsolver/package.nix b/pkgs/by-name/li/libamplsolver/package.nix
index 7f4343dea2aa..129307101b48 100644
--- a/pkgs/by-name/li/libamplsolver/package.nix
+++ b/pkgs/by-name/li/libamplsolver/package.nix
@@ -25,9 +25,15 @@ stdenv.mkDerivation {
     })
   ];
 
-  # Allow install_name_tool rewrite paths on darwin.
-  #   error: install_name_tool: changing install names or rpaths can't be redone for: /nix/store/...-libamplsolver-.../lib/libamplsolver.dylib (for architecture arm64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
-  NIX_LDFLAGS = lib.optional stdenv.hostPlatform.isDarwin "-headerpad_max_install_names";
+  env = {
+    # For non-trapping FP architectures like loongarch64 and riscv64
+    NIX_CFLAGS_COMPILE = lib.optionalString (
+      stdenv.hostPlatform.isRiscV64 || stdenv.hostPlatform.isLoongArch64
+    ) "-DNO_fpu_control";
+    # Allow install_name_tool rewrite paths on darwin.
+    #   error: install_name_tool: changing install names or rpaths can't be redone for: /nix/store/...-libamplsolver-.../lib/libamplsolver.dylib (for architecture arm64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
+    NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-headerpad_max_install_names";
+  };
 
   installPhase = ''
     runHook preInstall
