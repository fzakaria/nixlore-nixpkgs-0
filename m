From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] passt: enable strictDeps
Date: Sun, 06 Dec 2026 17:28:46 +0000
Message-ID: <598381.patch.4aa9e31ad7a2@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/4aa9e31ad7a2084ef2e28a0a0aa44ede6b21dd9a
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passt/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pa/passt/package.nix b/pkgs/by-name/pa/passt/package.nix
index ad5d4dfce02c..a79eaae5f86f 100644
--- a/pkgs/by-name/pa/passt/package.nix
+++ b/pkgs/by-name/pa/passt/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  bashNonInteractive,
   stdenv,
   buildPackages,
   fetchurl,
@@ -20,6 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   separateDebugInfo = true;
 
+  strictDeps = true;
+
+  # Shebang of the installed doc/demo.sh
+  buildInputs = [ bashNonInteractive ];
+
   postPatch = ''
     substituteInPlace Makefile --replace-fail \
       'PAGE_SIZE=$(shell getconf PAGE_SIZE)' \
