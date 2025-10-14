From: "Victor Freire" <victor@freire.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.rust-lang.rust-analyzer: fix keytar issue on darwin
Date: Tue, 14 Oct 2025 16:23:07 +0000
Message-ID: <451992.patch.d157322b75eb@nixpkgs.nixlore.dev>
In-Reply-To: <451992@nixpkgs.nixlore.dev>
References: <451992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451992/commits/d157322b75ebe7e4468fd1e86be313c38fb9982a
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/rust-lang.rust-analyzer/default.nix  | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
index 2f9d65366c08..3de3817de808 100644
--- a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
@@ -1,4 +1,5 @@
 {
+  clang_20,
   pkgsBuildBuild,
   lib,
   fetchFromGitHub,
@@ -9,7 +10,7 @@
   moreutils,
   esbuild,
   pkg-config,
-  libsecret,
+  stdenv,
   setDefaultServerPath ? true,
 }:
 
@@ -43,7 +44,9 @@ let
       esbuild
       # Required by `keytar`, which is a dependency of `vsce`.
       pkg-config
-    ];
+
+    ]
+    ++ lib.optionals stdenv.isDarwin [ clang_20 ]; # clang_21 breaks keytar
 
     # Follows https://github.com/rust-lang/rust-analyzer/blob/41949748a6123fd6061eb984a47f4fe780525e63/xtask/src/dist.rs#L39-L65
     installPhase = ''
