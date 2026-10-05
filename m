From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vg: don't override fixup phase
Date: Mon, 05 Oct 2026 09:32:31 +0000
Message-ID: <570449.patch.a0581a369a6d@nixpkgs.nixlore.dev>
In-Reply-To: <570449@nixpkgs.nixlore.dev>
References: <570449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570449/commits/a0581a369a6d42e4e86f355ed363304972da1972
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and strip files properly.
---
 pkgs/by-name/vg/vg/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/vg/vg/package.nix b/pkgs/by-name/vg/vg/package.nix
index aa8f51cf6a7a..b0c80a267db5 100644
--- a/pkgs/by-name/vg/vg/package.nix
+++ b/pkgs/by-name/vg/vg/package.nix
@@ -185,18 +185,18 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  fixupPhase = ''
-    runHook preFixup
-
-    for bin in $out/bin/* ; do
-      patchelf --allowed-rpath-prefixes /nix/store --shrink-rpath $bin
-      patchelf --set-rpath "$out/lib:$(patchelf --print-rpath $bin)" $bin
+  preFixup = ''
+    # Link-time RUNPATHs still point at the build tree (/build/source/lib),
+    # which is a forbidden reference in the output (audit-tmpdir).
+    #
+    # To fix this, we drop everything outside /nix/store, then point at the
+    # copies of those libs installed in $out/lib so the binaries can resolve
+    # them.
+    for elf in $out/bin/* $out/lib/*.so* ; do
+      [[ -f "$elf" && ! -L "$elf" ]] || continue
+      patchelf --allowed-rpath-prefixes /nix/store --shrink-rpath "$elf"
+      patchelf --set-rpath "$out/lib:$(patchelf --print-rpath "$elf")" "$elf"
     done
-
-    # remove debugging symbols that make the binary bloated in size
-    strip -d $out/bin/vg
-
-    runHook postFixup
   '';
 
   passthru = {
