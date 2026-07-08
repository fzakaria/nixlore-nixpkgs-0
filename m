From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpython: strip llvm IR LTO debuginfo
Date: Wed, 08 Jul 2026 02:55:26 +0000
Message-ID: <539444.patch.f4bed0be9baf@nixpkgs.nixlore.dev>
In-Reply-To: <539444@nixpkgs.nixlore.dev>
References: <539444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539444/commits/f4bed0be9baf065b36837fd97e2e7a96dd5b93be
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin, it may carry spurious refs to apple-sdk which bloats its
closure size from ~100MB to ~1.5GB.

This is because llvm-strip does not support IR, see:
- https://github.com/llvm/llvm-project/issues/42035
- https://github.com/llvm/llvm-project/issues/89369
- https://github.com/llvm/llvm-project/issues/176398

Note: since the fixup code assumes thin LTO, we pass an explicit
--with-lto=thin to match it. On most python versions it's a no-op, but
for python 3.11 and below, it flips the mode from full to thin. An
alternative could be to apply the fixup on python 3.12+ only, retaining
current full LTO mode for python 3.11 and below (and leaving this older
version with bloated closure).

Assisted-by: Codex gpt-5.6-sol max
---
 .../interpreters/python/cpython/default.nix   | 51 ++++++++++++++++---
 1 file changed, 45 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index fe45d8d6fe71..5afa09a21676 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -232,6 +232,8 @@ let
       ];
     };
 
+  configDirPrefix = "lib/${passthru.libPrefix}/config-${passthru.pythonVersion}";
+
   version = with sourceVersion; "${major}.${minor}.${patch}${suffix}";
 
   nativeBuildInputs = [
@@ -510,7 +512,10 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-suffix=${execSuffix}"
   ]
   ++ optionals enableLTO [
-    "--with-lto"
+    # The fixup below assumes ThinLTO bitcode. Request it explicitly with Clang
+    # instead of relying on CPython's version-dependent default policy; Python
+    # 3.11, in particular, preserves the historical full-LTO default.
+    (if stdenv.cc.isClang then "--with-lto=thin" else "--with-lto")
   ]
   ++ optionals (!static && !enableFramework) [
     "--enable-shared"
@@ -674,7 +679,7 @@ stdenv.mkDerivation (finalAttrs: {
       # Get rid of retained dependencies on -dev packages, and remove
       # some $TMPDIR references to improve binary reproducibility.
       # Note that the .pyc file of _sysconfigdata.py should be regenerated!
-      for i in $out/lib/${libPrefix}/_sysconfigdata*.py $out/lib/${libPrefix}/config-${sourceVersion.major}.${sourceVersion.minor}*/Makefile; do
+      for i in $out/lib/${libPrefix}/_sysconfigdata*.py "$out/${configDirPrefix}"*/Makefile; do
          sed -i $i -e "s|$TMPDIR|/no-such-path|g"
       done
 
@@ -758,10 +763,44 @@ stdenv.mkDerivation (finalAttrs: {
       linkDLLsInfolder $out/lib/python*/lib-dynload/
     '';
 
-  preFixup = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-    # Ensure patch-shebangs uses shebangs of host interpreter.
-    export PATH=${lib.makeBinPath [ "$out" ]}:$PATH
-  '';
+  preFixup =
+    lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+      # Ensure patch-shebangs uses shebangs of host interpreter.
+      export PATH=${lib.makeBinPath [ "$out" ]}:$PATH
+    ''
+    + lib.optionalString (enableLTO && stdenv.cc.isClang && !enableDebug) ''
+      # ThinLTO debug metadata in libpython.a retains references to the SDK.
+      opt=${lib.getExe' stdenv.cc.cc.libllvm "opt"}
+      llvmAr=${lib.getExe' stdenv.cc.cc.libllvm "llvm-ar"}
+
+      for archive in "$out/${configDirPrefix}"*/libpython*.a; do
+        work="$(mktemp -d)"
+        mapfile -t members < <("$llvmAr" t "$archive")
+
+        # Sanity check: bulk extraction cannot distinguish duplicate archive
+        # members. Revisit this if libpython ever contains duplicate names.
+        duplicateMembers="$(printf '%s\n' "''${members[@]}" | sort | uniq -d)"
+        if [[ -n "$duplicateMembers" ]]; then
+          echo "duplicate members in $archive:" >&2
+          printf '%s\n' "$duplicateMembers" >&2
+          exit 1
+        fi
+
+        "$llvmAr" x --output "$work" "$archive"
+
+        for member in "''${members[@]}"; do
+          "$opt" -strip-debug -module-summary -module-hash \
+            "$work/$member" -o "$work/$member.stripped"
+          mv "$work/$member.stripped" "$work/$member"
+        done
+
+        (
+          cd "$work"
+          "$llvmAr" rs "$archive" "''${members[@]}"
+        )
+        rm -rf "$work"
+      done
+    '';
 
   # Add CPython specific setup-hook that configures distutils.sysconfig to
   # always load sysconfigdata from host Python.
