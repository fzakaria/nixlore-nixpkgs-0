From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neovim-unwrapped: add gettext for non glibc
Date: Wed, 07 Jan 2026 15:45:49 +0000
Message-ID: <477782.patch.b836497f2e93@nixpkgs.nixlore.dev>
In-Reply-To: <477782@nixpkgs.nixlore.dev>
References: <477782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477782/commits/b836497f2e93dfd6bcb646ad295fcc9b560ccf26
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libintl dependency not provided with strictDeps enabled, providing
libintl for non glibc platforms

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index b794713dc0d3..5f64508fae60 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -145,6 +145,10 @@ stdenv.mkDerivation (
     ++ lib.optionals finalAttrs.finalPackage.doCheck [
       glibcLocales
       procps
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.libc != "glibc") [
+      # Provide libintl for non-glibc platforms
+      gettext
     ];
 
     doCheck = false;
