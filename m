From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zelda64recomp: fix building with llvm 22+
Date: Sat, 05 Dec 2026 21:11:24 +0000
Message-ID: <598104.patch.7813a1846737@nixpkgs.nixlore.dev>
In-Reply-To: <598104@nixpkgs.nixlore.dev>
References: <598104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598104/commits/7813a18467376baca2789fe2d34a9b99cee7282e
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zelda64recomp/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ze/zelda64recomp/package.nix b/pkgs/by-name/ze/zelda64recomp/package.nix
index 623360b63c20..472a6a18e00f 100644
--- a/pkgs/by-name/ze/zelda64recomp/package.nix
+++ b/pkgs/by-name/ze/zelda64recomp/package.nix
@@ -131,6 +131,12 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     # error: variable 'empty_string' is uninitialized when passed as a const pointer argument here
     substituteInPlace lib/rt64/src/contrib/imgui/imgui_widgets.cpp \
       --replace-fail "IMSTB_TEXTEDIT_CHARTYPE empty_string;" "IMSTB_TEXTEDIT_CHARTYPE empty_string = 0;"
+
+    # Fix llvm 22+ error:
+    # error: incompatible pointer types passing 'Actor *' (aka 'struct Actor *') to
+    # parameter of type 'EnTest7 *' (aka 'struct EnTest7 *') [-Wincompatible-pointer-types]
+    substituteInPlace patches/skip_sos.c \
+      --replace-fail "func_80AF2350(thisx, play);" "func_80AF2350(this, play);"
   '';
 
   # This is required or else nothing will build
