From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ovito: fix build with GCC 16
Date: Mon, 09 Nov 2026 22:44:19 +0000
Message-ID: <585748.patch.0056be7c42ce@nixpkgs.nixlore.dev>
In-Reply-To: <585748@nixpkgs.nixlore.dev>
References: <585748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585748/commits/0056be7c42ce9358d78341ac03a656598c03a3a4
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LinesColorCodingModifierDelegate is not marked OVITO_STDMOD_EXPORT, so
with -fvisibility=hidden its __OOClass_instance stays private to
StdMod.so. GCC 16 speculatively devirtualizes the delegate call in
ColorCodingModifierEditor to that class's inline getOOClass(), and
StdModGui.so then fails to link:

  undefined reference to `Ovito::LinesColorCodingModifierDelegate::__OOClass_instance'

Export the class, matching its sibling ColorCodingModifierDelegate.
Upstream v3.17.2 still lacks the export.
---
 pkgs/by-name/ov/ovito/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ov/ovito/package.nix b/pkgs/by-name/ov/ovito/package.nix
index 92b0d130232a..85ae87efc1e1 100644
--- a/pkgs/by-name/ov/ovito/package.nix
+++ b/pkgs/by-name/ov/ovito/package.nix
@@ -36,6 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace src/ovito/core/CMakeLists.txt \
       --replace-fail " IF(OVITO_BUILD_CONDA)" " IF(TRUE)"
+
+    # GCC 16 devirtualization makes StdModGui reference this class, so it must be exported to link
+    substituteInPlace src/ovito/stdmod/modifiers/ColorCodingModifier.h \
+      --replace-fail "class LinesColorCodingModifierDelegate :" \
+                     "class OVITO_STDMOD_EXPORT LinesColorCodingModifierDelegate :"
   '';
 
   nativeBuildInputs = [
