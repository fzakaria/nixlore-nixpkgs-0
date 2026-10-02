From: =?utf-8?q?=C3=93lafur_Bjarki_Bogason?= <olafur@genkiinstruments.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3: drop toolchain references from the LTO libpython on darwin
Date: Fri, 02 Oct 2026 14:17:47 +0000
Message-ID: <569465.patch.240ea7933bfb@nixpkgs.nixlore.dev>
In-Reply-To: <569465@nixpkgs.nixlore.dev>
References: <569465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569465/commits/240ea7933bfbd1adef787c3c5118a1c304b02b18
X-GitHub-Login: multivac61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin CPython is built --with-lto, so the static libpython in
lib/python3.X/config-*/ is an archive of LLVM bitcode. Its string tables
hold store paths without the leading /nix/, e.g.

  ...PyType_GetTypeDataSizestore/<hash>-clang-wrapper-21.1.8/resource...

nuke-refs, which postInstall already runs over config-* for #51668,
only matches complete /nix/store/<hash>- paths and leaves these alone.
The surviving hashes are enough for Nix's reference scanner, so every
python3 on darwin depended on clang-wrapper, apple-sdk, llvm and cctools
at runtime: its closure is 1.3 GiB, almost all of it toolchain.

Rewrite the remaining hashes in the archive in place. The replacement
has the same length, so the bitcode stays valid; all 189 members still
round-trip through llvm-dis. It only applies to clang LTO builds, so
Linux with GCC is unchanged.

aarch64-darwin python3-3.14.7 closure: 1.3 GiB -> 138.9 MiB.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 .../interpreters/python/cpython/default.nix          | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 35a356e30a30..e2baf44afcd3 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -688,6 +688,18 @@ stdenv.mkDerivation (finalAttrs: {
       find $out/lib -name '_sysconfig_vars*.json*' -print -exec nuke-refs ${keep-references} '{}' +
       ln -s "$out/lib/${libPrefix}/"_sysconfig_vars*.json "$out/${sitePackages}/"
     ''
+    + optionalString (enableLTO && stdenv.cc.isClang) ''
+      # With clang, --with-lto turns the static libpython in config-* into an
+      # archive of LLVM bitcode. Its string tables hold store paths without the
+      # leading "${builtins.storeDir}/", which nuke-refs above does not match,
+      # so references to the compiler wrapper and the SDK survived and pulled
+      # the whole toolchain into python's runtime closure. Rewrite the
+      # remaining hashes in place; the replacement keeps the length, so the
+      # bitcode stays valid.
+      LC_ALL=C sed -i -E \
+        's#${baseNameOf builtins.storeDir}/[a-z0-9]{32}-#${baseNameOf builtins.storeDir}/${lib.strings.replicate 32 "e"}-#g' \
+        $out/lib/python*/config-*/libpython*.a
+    ''
     + optionalString stripConfig ''
       rm -R $out/bin/python*-config $out/lib/python*/config-*
     ''
