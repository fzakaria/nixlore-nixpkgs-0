From: =?utf-8?q?Sebasti=C3=A1n_Zavala_Villag=C3=B3mez?= <sebaszv@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ugrep: add optional filter utils wrapping & gnugrep replacement symlinks
Date: Mon, 15 Sep 2025 07:51:17 +0000
Message-ID: <443087.patch.faf2de06835a@nixpkgs.nixlore.dev>
In-Reply-To: <443087@nixpkgs.nixlore.dev>
References: <443087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443087/commits/faf2de06835a7c61fc302f408cbf190d4419709f
X-GitHub-Login: sebaszv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ugrep+` and `ug+` commands are the same as the
`ugrep` and `ug` commands, but also use filters to
search PDFs, documents, e-books, image metadata,
when these filter tools are present:
- pdftotext
- antiword
- pandoc
- exiftool

`ugrep+` and `ug+` can now be wrapped to make those
utils accessible without the need for users to clutter
their environments through installing them. This is
opt-in with the `wrapWithFilterUtils` flag since these
packages grow the closure size massively.

A `createGrepReplacementLinks` flag was also added to
optionally create symlinks to serve as `gnugrep` drop-in
replacements. This works just like with `coreutils`. We
ensure that these variants beat `gnugrep`'s priority value
so `ugrep` wins when building `system-path` with `buildEnv`.
---
 doc/release-notes/rl-2511.section.md |  5 ++
 pkgs/by-name/ug/ugrep/package.nix    | 86 +++++++++++++++++++++++-----
 2 files changed, 78 insertions(+), 13 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 5e22edd9f6dc..50bbc8883bb7 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -370,3 +370,8 @@
 - `cloudflare-ddns`: Added package cloudflare-ddns.
 
 - `lib.cli.toCommandLine`, `lib.cli.toCommandLineShell`, `lib.cli.toCommandLineGNU` and `lib.cli.toCommandLineShellGNU` have been added to address multiple issues in `lib.cli.toGNUCommandLine` and `lib.cli.toGNUCommandLineShell`.
+
+- `ugrep`: Added `wrapWithFilterUtils` package flag for optionally wrapping `ugrep+` and `ug+` with filter utilities for grepping other file types.
+
+- `ugrep`: Added `createGrepReplacementLinks` package flag for optionally creating drop-in replacement symlinks for `gnugrep`.
+
diff --git a/pkgs/by-name/ug/ugrep/package.nix b/pkgs/by-name/ug/ugrep/package.nix
index 5765e0898b09..14880464bb59 100644
--- a/pkgs/by-name/ug/ugrep/package.nix
+++ b/pkgs/by-name/ug/ugrep/package.nix
@@ -13,6 +13,28 @@
   xz,
   zlib,
   zstd,
+  # The `ugrep+` and `ug+` commands are the same as the
+  # `ugrep` and `ug` commands, but also use filters to
+  # search PDFs, documents, e-books, image metadata,
+  # when these filter tools are present:
+  poppler-utils, # Provides `pdftotext`.
+  antiword,
+  pandoc,
+  exiftool,
+  # Alleviates the need for users to pollute their
+  # environment with these packages, but grows the
+  # closure size massively; hence this is opt-in.
+  wrapWithFilterUtils ? false,
+  # `ugrep` has a compatibility mode for the `gnugrep`
+  # variants. When `$0` is one of the variants, `ugrep`
+  # behaves like it to be drop-in compatible. This can
+  # be done simply through symlinks, just like is done
+  # with `coreutils`. These will of course shadow the
+  # `pkgs.gnugrep` binaries in `system-path`.
+  createGrepReplacementLinks ? false,
+  # All we need is its `meta.priority` to ensure `ugrep`
+  # beats it.
+  gnugrep,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -41,8 +63,39 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postFixup = ''
+    # Needed because `ug+` and `ugrep+` are
+    # just scripts that call `ug` or `ugrep`
+    # with certain arguments. They must be
+    # reachable.
     for i in ug+ ugrep+; do
-      wrapProgram "$out/bin/$i" --prefix PATH : "$out/bin"
+      wrapProgram "$out/bin/$i" --prefix PATH : "${
+        lib.makeBinPath (
+          [ "$out" ]
+          ++ (lib.optionals wrapWithFilterUtils [
+            poppler-utils
+            antiword
+            pandoc
+            exiftool
+          ])
+        )
+      }"
+    done
+  ''
+  + lib.optionalString createGrepReplacementLinks ''
+    # These will be made relative by the
+    # `_makeSymlinksRelativeInAllOutputs`
+    # `postFixupHook`.
+    for i in ${
+      lib.concatStringsSep " " [
+        "grep"
+        "egrep"
+        "fgrep"
+        "zgrep"
+        "zegrep"
+        "zfgrep"
+      ]
+    }; do
+      ln -s "$out/bin/ugrep" "$out/bin/$i"
     done
   '';
 
@@ -52,16 +105,23 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
-  meta = with lib; {
-    description = "Ultra fast grep with interactive query UI";
-    homepage = "https://github.com/Genivia/ugrep";
-    changelog = "https://github.com/Genivia/ugrep/releases/tag/v${finalAttrs.version}";
-    maintainers = with maintainers; [
-      numkem
-      mikaelfangel
-    ];
-    license = licenses.bsd3;
-    platforms = platforms.all;
-    mainProgram = "ug";
-  };
+  meta =
+    with lib;
+    {
+      description = "Ultra fast grep with interactive query UI";
+      homepage = "https://github.com/Genivia/ugrep";
+      changelog = "https://github.com/Genivia/ugrep/releases/tag/v${finalAttrs.version}";
+      maintainers = with maintainers; [
+        numkem
+        mikaelfangel
+      ];
+      license = licenses.bsd3;
+      platforms = platforms.all;
+      mainProgram = "ug";
+    }
+    # Needed to ensure that the grep replacements take precedence over
+    # `gnugrep` when installed. Lower priority values win.
+    // lib.optionalAttrs createGrepReplacementLinks {
+      priority = (gnugrep.meta.priority or meta.defaultPriority) - 1;
+    };
 })
