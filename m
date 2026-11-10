From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] scan-build-py: drop broken updateScript
Date: Tue, 10 Nov 2026 05:35:24 +0000
Message-ID: <585926.patch.2b30fd397007@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/2b30fd39700731e70792b061076eaf1d39c93dfc
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/sc/scan-build-py/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sc/scan-build-py/package.nix b/pkgs/by-name/sc/scan-build-py/package.nix
index 8a50f0324239..680de8b1297d 100644
--- a/pkgs/by-name/sc/scan-build-py/package.nix
+++ b/pkgs/by-name/sc/scan-build-py/package.nix
@@ -32,6 +32,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     (lib.makeBinPath [ clang-unwrapped ])
   ];
 
+  # The src and version come from clang-unwrapped
+  passthru.updateScript = null;
+
   meta = {
     description = "intercepts the build process to generate a compilation database";
     homepage = "https://github.com/llvm/llvm-project/tree/llvmorg-${finalAttrs.version}/clang/tools/scan-build-py/";
