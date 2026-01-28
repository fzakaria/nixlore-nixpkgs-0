From: "WeetHet" <stas.ale66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixtamal: fix build on darwin
Date: Wed, 28 Jan 2026 17:37:50 +0000
Message-ID: <484796.patch.03631646abfc@nixpkgs.nixlore.dev>
In-Reply-To: <484796@nixpkgs.nixlore.dev>
References: <484796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484796/commits/03631646abfc3da268da8af9b9b16566b0ef8144
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixtamal/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
index b09b8969a834..7f525b9ddf78 100644
--- a/pkgs/by-name/ni/nixtamal/package.nix
+++ b/pkgs/by-name/ni/nixtamal/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  stdenv,
   fetchdarcs,
   python3Packages,
   ocamlPackages,
+  darwin,
   makeBinaryWrapper,
   coreutils,
   nix-prefetch-darcs,
@@ -31,6 +33,9 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     # For manpages
     python3Packages.docutils
     python3Packages.pygments
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.sigtool
   ];
 
   buildInputs = with ocamlPackages; [
