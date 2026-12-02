From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] fastnlo-toolkit: unbreak on darwin
Date: Wed, 02 Dec 2026 07:37:27 +0000
Message-ID: <596464.patch.73d91c41fcf8@nixpkgs.nixlore.dev>
In-Reply-To: <596464@nixpkgs.nixlore.dev>
References: <596464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596464/commits/73d91c41fcf80b760dc89cf2beb9406b8419030d
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/fa/fastnlo-toolkit/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fastnlo-toolkit/package.nix b/pkgs/by-name/fa/fastnlo-toolkit/package.nix
index 926e0a89db62..60cba1f86769 100644
--- a/pkgs/by-name/fa/fastnlo-toolkit/package.nix
+++ b/pkgs/by-name/fa/fastnlo-toolkit/package.nix
@@ -27,6 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "import sys, os, py_compile, imp" "import sys, os, py_compile, importlib" \
       --replace-fail "imp." "importlib." \
       --replace-fail "hasattr(imp" "hasattr(importlib"
+  ''
+  + lib.optionalString (withPython && stdenv.hostPlatform.isDarwin) ''
+    # Regenerate SWIG bindings for C++17+ libc++ compatibility and allow dynamic Python symbol lookup
+    rm -f pyext/fastnlo_wrap.cc pyext/fastnlo_wrap.h pyext/fastnlo.py
+    mkdir -p pyext/.deps
+    substituteInPlace pyext/Makefile.in \
+      --replace-fail "_fastnlo_la_LDFLAGS = -module -shared -avoid-version" \
+                     "_fastnlo_la_LDFLAGS = -module -shared -avoid-version -Wl,-undefined,dynamic_lookup"
   '';
 
   patches = [
@@ -103,6 +111,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ veprbl ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
