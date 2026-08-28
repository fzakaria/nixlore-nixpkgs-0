From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] gccNGPackages: do not apply backports that GCC 16 already carries
Date: Fri, 28 Aug 2026 05:33:13 +0000
Message-ID: <557254.patch.a29c2578da77@nixpkgs.nixlore.dev>
In-Reply-To: <557254@nixpkgs.nixlore.dev>
References: <557254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557254/commits/a29c2578da7700c5e2e154b18bbe114eac15ffd8
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the patches here are cherry-picks of upstream commits, and eight of
them are in the `releases/gcc-16` branch. Applying them to 16 would simply
fail, so gate them on the version and split each list in two: the block that
is only for GCC 15, then the block that applies to both.

In `libatomic` that accounts for the whole list. Its second patch is the
hand-edit of the generated `aclocal.m4` that `fetchpatch` cannot carry for
the first, and 16 already includes `../config/gthr.m4` there.

The remainder of the driver series is trunk-only, so it stays unconditional,
as do the ones not upstream anywhere yet.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../compilers/gcc/ng/common/gcc/default.nix   | 178 +++++++++---------
 .../gcc/ng/common/libatomic/default.nix       |   6 +-
 .../gcc/ng/common/libgcc/default.nix          |  81 ++++----
 .../gcc/ng/common/libstdcxx/default.nix       |  64 ++++---
 4 files changed, 174 insertions(+), 155 deletions(-)

diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
index e0cb63527111..3803aadf9d1c 100644
--- a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
@@ -59,92 +59,98 @@ stdenv.mkDerivation (finalAttrs: {
     "info"
   ];
 
-  patches = [
-    (fetchpatch {
-      name = "for_each_path-functional-programming.patch";
-      url = "https://github.com/gcc-mirror/gcc/commit/f23bac62f46fc296a4d0526ef54824d406c3756c.diff";
-      hash = "sha256-J7SrypmVSbvYUzxWWvK2EwEbRsfGGLg4vNZuLEe6Xe0=";
-    })
-    (fetchpatch {
-      name = "find_a_program-separate-from-find_a_file.patch";
-      url = "https://github.com/gcc-mirror/gcc/commit/948eb02800777d0318ee2a38bf32076afee739f2.diff";
-      hash = "sha256-doXak3VfdWR/BP9XiJaU7uJz7rex78N1oaW6CqYwKaQ=";
-    })
-    (fetchpatch {
-      name = "simplify-find_a_program-and-find_a_file.patch";
-      url = "https://github.com/gcc-mirror/gcc/commit/073b4656d07e40f83a1db7f4462ab2d68b1875a2.diff";
-      hash = "sha256-kW6ZHyMzsn7snUBuDx4XLriaFGWZ1fixNc9UH8O5els=";
-    })
-    (fetchpatch {
-      name = "for_each_path-fix-uninitialized-ret-PR121806.patch";
-      url = "https://github.com/gcc-mirror/gcc/commit/6b008944e7bc3a342a734c4fcf1001d63fd0a6f8.diff";
-      hash = "sha256-preG5DdRX+a0NIebsapAVnqiLYtPjsR4H5BkAXL/65g=";
-    })
-    (fetchpatch {
-      name = "for_each_path-pass-machine-specific.patch";
-      url = "https://github.com/gcc-mirror/gcc/commit/f62f68e7c4bde0385fbd2dba3e926586dd2f1281.diff";
-      hash = "sha256-NsgGnTMQTnz1c4urr6jeoGOzQ4xeJ/p+F53osNDYDCA=";
-    })
-    (fetchpatch {
-      name = "find_a_program-search-with-machine-prefix.patch";
-      url = "https://github.com/gcc-mirror/gcc/commit/a514707ffd7d58b140686036c2dece43ecb7d33c.diff";
-      hash = "sha256-54/HzM+aeWq8CTkQu8Pualqc/LgRLS0+8EY8uPUsD+s=";
-    })
-
-    # Make --disable-fixinclude compatible with Cygwin
-    (fetchpatch {
-      name = "mingw-drop-obsolete-STMP_FIXINC-override.patch";
-      url = "https://github.com/gcc-mirror/gcc/commit/7fb73dd7bb8aabab1416f0b28e6df45131a8e8ab.diff";
-      hash = "sha256-FmFJISfXt+/TCRcd4rYfwacBiTqu+/OKw0VvLh46Hz0=";
-    })
-
-    # Not upstream yet; a follow-up to the series above (drop the `/raw` to
-    # read them). They extend that series' `<target>-as` preference to `PATH`,
-    # where we put the cross toolchain, so a cross compiler finds its tools
-    # the way a native one does. See below for the problems `--with-as` and
-    # `--with-ld` cause, and thus why we want to avoid them.
-    (fetchpatch {
-      name = "driver-factor-out-env-path-parsing.patch";
-      url = "https://inbox.sourceware.org/gcc-patches/20260810065714.2215299-1-git@JohnEricson.me/raw";
-      hash = "sha256-2qUUMWuyxX4mVaBPeNnHIiMl/aN7ejWM5stTSFWxD7g=";
-    })
-    (fetchpatch {
-      name = "driver-search-PATH-ourselves.patch";
-      url = "https://inbox.sourceware.org/gcc-patches/20260810065714.2215299-2-git@JohnEricson.me/raw";
-      # The posted patch is against trunk, which spells this cast with the C++
-      # operator.  GCC 15 still uses the CONST_CAST macro, and the line is
-      # context rather than a change, so it cannot fuzz-match.  Rewrite it
-      # here rather than keeping a forked copy of the whole patch.
-      postFetch = ''
-        substituteInPlace "$out" \
-          --replace-fail 'string, const_cast<char **> (commands[i].argv),' \
-                         'string, CONST_CAST (char **, commands[i].argv),'
-      '';
-      hash = "sha256-uD8xJxQus2qyNgNDN/63WnURNuUJFDkhaXPph7g/DIk=";
-    })
-    (fetchpatch {
-      name = "driver-search-PATH-machine-prefix.patch";
-      url = "https://inbox.sourceware.org/gcc-patches/20260810065714.2215299-3-git@JohnEricson.me/raw";
-      hash = "sha256-Q5CJpJKD11kadIKselQdHgNe26GqojpyAAmlAyHnsB0=";
-    })
-
-    (getVersionFile "gcc/fix-collect2-paths.diff")
-
-    # From the posting to gcc-patches, which covers every component that links
-    # libbacktrace. Take only this component's non-generated files: the
-    # generated ones are rebuilt by `autoreconfHook269` below, against a GCC
-    # slightly different from the one the patch was made against.
-    (fetchpatch {
-      name = "system-libbacktrace.patch";
-      url = "https://inbox.sourceware.org/gcc-patches/20260814013206.3818461-1-git@JohnEricson.me/raw";
-      includes = [
-        "config/libbacktrace.m4"
-        "gcc/configure.ac"
-        "gcc/Makefile.in"
-      ];
-      hash = "sha256-i+J4B5f+zrXERPqJxwjEm/JHZhDsV6Gmxx/n9+G0shM=";
-    })
-  ];
+  patches =
+    # Backports of commits that are in the GCC 16 release branch already.
+    lib.optionals (lib.versionOlder release_version "16") [
+      (fetchpatch {
+        name = "for_each_path-functional-programming.patch";
+        url = "https://github.com/gcc-mirror/gcc/commit/f23bac62f46fc296a4d0526ef54824d406c3756c.diff";
+        hash = "sha256-J7SrypmVSbvYUzxWWvK2EwEbRsfGGLg4vNZuLEe6Xe0=";
+      })
+      (fetchpatch {
+        name = "for_each_path-fix-uninitialized-ret-PR121806.patch";
+        url = "https://github.com/gcc-mirror/gcc/commit/6b008944e7bc3a342a734c4fcf1001d63fd0a6f8.diff";
+        hash = "sha256-preG5DdRX+a0NIebsapAVnqiLYtPjsR4H5BkAXL/65g=";
+      })
+
+      # Make --disable-fixinclude compatible with Cygwin
+      (fetchpatch {
+        name = "mingw-drop-obsolete-STMP_FIXINC-override.patch";
+        url = "https://github.com/gcc-mirror/gcc/commit/7fb73dd7bb8aabab1416f0b28e6df45131a8e8ab.diff";
+        hash = "sha256-FmFJISfXt+/TCRcd4rYfwacBiTqu+/OKw0VvLh46Hz0=";
+      })
+    ]
+    # Backports of commits that are on trunk only, and so are still needed for
+    # GCC 16.
+    ++ [
+      (fetchpatch {
+        name = "find_a_program-separate-from-find_a_file.patch";
+        url = "https://github.com/gcc-mirror/gcc/commit/948eb02800777d0318ee2a38bf32076afee739f2.diff";
+        hash = "sha256-doXak3VfdWR/BP9XiJaU7uJz7rex78N1oaW6CqYwKaQ=";
+      })
+      (fetchpatch {
+        name = "simplify-find_a_program-and-find_a_file.patch";
+        url = "https://github.com/gcc-mirror/gcc/commit/073b4656d07e40f83a1db7f4462ab2d68b1875a2.diff";
+        hash = "sha256-kW6ZHyMzsn7snUBuDx4XLriaFGWZ1fixNc9UH8O5els=";
+      })
+      (fetchpatch {
+        name = "for_each_path-pass-machine-specific.patch";
+        url = "https://github.com/gcc-mirror/gcc/commit/f62f68e7c4bde0385fbd2dba3e926586dd2f1281.diff";
+        hash = "sha256-NsgGnTMQTnz1c4urr6jeoGOzQ4xeJ/p+F53osNDYDCA=";
+      })
+      (fetchpatch {
+        name = "find_a_program-search-with-machine-prefix.patch";
+        url = "https://github.com/gcc-mirror/gcc/commit/a514707ffd7d58b140686036c2dece43ecb7d33c.diff";
+        hash = "sha256-54/HzM+aeWq8CTkQu8Pualqc/LgRLS0+8EY8uPUsD+s=";
+      })
+
+      # Not upstream yet; a follow-up to the series above (drop the `/raw` to
+      # read them). They extend that series' `<target>-as` preference to `PATH`,
+      # where we put the cross toolchain, so a cross compiler finds its tools
+      # the way a native one does. See below for the problems `--with-as` and
+      # `--with-ld` cause, and thus why we want to avoid them.
+      (fetchpatch {
+        name = "driver-factor-out-env-path-parsing.patch";
+        url = "https://inbox.sourceware.org/gcc-patches/20260810065714.2215299-1-git@JohnEricson.me/raw";
+        hash = "sha256-2qUUMWuyxX4mVaBPeNnHIiMl/aN7ejWM5stTSFWxD7g=";
+      })
+      (fetchpatch {
+        name = "driver-search-PATH-ourselves.patch";
+        url = "https://inbox.sourceware.org/gcc-patches/20260810065714.2215299-2-git@JohnEricson.me/raw";
+        # The posted patch is against trunk, which spells this cast with the C++
+        # operator.  GCC 15 still uses the CONST_CAST macro, and the line is
+        # context rather than a change, so it cannot fuzz-match.  Rewrite it
+        # here rather than keeping a forked copy of the whole patch.
+        postFetch = ''
+          substituteInPlace "$out" \
+            --replace-fail 'string, const_cast<char **> (commands[i].argv),' \
+                           'string, CONST_CAST (char **, commands[i].argv),'
+        '';
+        hash = "sha256-uD8xJxQus2qyNgNDN/63WnURNuUJFDkhaXPph7g/DIk=";
+      })
+      (fetchpatch {
+        name = "driver-search-PATH-machine-prefix.patch";
+        url = "https://inbox.sourceware.org/gcc-patches/20260810065714.2215299-3-git@JohnEricson.me/raw";
+        hash = "sha256-Q5CJpJKD11kadIKselQdHgNe26GqojpyAAmlAyHnsB0=";
+      })
+
+      (getVersionFile "gcc/fix-collect2-paths.diff")
+
+      # From the posting to gcc-patches, which covers every component that links
+      # libbacktrace. Take only this component's non-generated files: the
+      # generated ones are rebuilt by `autoreconfHook269` below, against a GCC
+      # slightly different from the one the patch was made against.
+      (fetchpatch {
+        name = "system-libbacktrace.patch";
+        url = "https://inbox.sourceware.org/gcc-patches/20260814013206.3818461-1-git@JohnEricson.me/raw";
+        includes = [
+          "config/libbacktrace.m4"
+          "gcc/configure.ac"
+          "gcc/Makefile.in"
+        ];
+        hash = "sha256-i+J4B5f+zrXERPqJxwjEm/JHZhDsV6Gmxx/n9+G0shM=";
+      })
+    ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/compilers/gcc/ng/common/libatomic/default.nix b/pkgs/development/compilers/gcc/ng/common/libatomic/default.nix
index ce51cf4dd520..bc83c8d9a7ca 100644
--- a/pkgs/development/compilers/gcc/ng/common/libatomic/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libatomic/default.nix
@@ -43,7 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
     ''
   );
 
-  patches = [
+  # Both are the same upstream change, which is in the GCC 16 release branch:
+  # the backport itself, and the hand-edit of the generated `aclocal.m4` that
+  # `fetchpatch` cannot carry. GCC 16 already includes `../config/gthr.m4`
+  # there.
+  patches = lib.optionals (lib.versionOlder release_version "16") [
     (fetchpatch {
       name = "custom-threading-model.patch";
       url = "https://github.com/gcc-mirror/gcc/commit/e5d853bbe9b05d6a00d98ad236f01937303e40c4.diff";
diff --git a/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix b/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix
index fbd3ba7afdfc..ac1398f7daff 100644
--- a/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix
@@ -127,44 +127,49 @@ stdenv.mkDerivation (finalAttrs: {
   # library's own headers, and `libgcc_s` links against it.
   buildInputs = lib.optional (threads != null) threads;
 
-  patches = [
-    (fetchpatch {
-      name = "delete-MACHMODE_H.patch";
-      url = "https://github.com/gcc-mirror/gcc/commit/493aae4b034d62054d5e7e54dc06cd9a8be54e29.diff";
-      hash = "sha256-oEk0lnI96RlpALWpb7J+GnrtgQsFVqDO57I/zjiqqTk=";
-    })
-    (fetchpatch {
-      name = "custom-threading-model.patch";
-      url = "https://github.com/gcc-mirror/gcc/commit/e5d853bbe9b05d6a00d98ad236f01937303e40c4.diff";
-      hash = "sha256-92LIttIXdh12/lRhivb2JTPpqUmGBRn+uKmR5pzuveo=";
-      includes = [
-        "config/*"
-        "libgcc/configure.ac"
-      ];
-    })
-    (fetchpatch {
-      name = "no-pie-cflags.patch";
-      url = "https://github.com/gcc-mirror/gcc/commit/77144dd3b6736e0166156bb509590d924375a4f1.diff";
-      hash = "sha256-QlxlTkWAK1dB7JiU5wz2iOW24gj3bFaeBpwb90oWwns=";
-      includes = [
-        "gcc/Makefile.in"
-        "gcc/configure.ac"
-        "libgcc/Makefile.in"
-        "libgcc/configure.ac"
-      ];
-    })
-    (fetchpatch {
-      name = "no-target-system-root.patch";
-      url = "https://github.com/gcc-mirror/gcc/commit/9947930b7ae923010c5061fd8fa6b1ec4f22f161.diff";
-      hash = "sha256-BZmpHpJuuyDmQMwpQhSgCZO0Rg7kXt8rTiJAT+e0sUw=";
-    })
-    (fetchpatch {
-      name = "regular-libdir-includedir.patch";
-      url = "https://inbox.sourceware.org/gcc-patches/20250717174911.1536129-1-git@JohnEricson.me/raw";
-      hash = "sha256-Cn7rvg1FI7H/26GzSe4pv5VW/gvwbwGqivAqEeawkwk=";
-    })
-    (getVersionFile "libgcc/force-regular-dirs.patch")
-  ];
+  patches =
+    # Backports of commits that are in the GCC 16 release branch already.
+    lib.optionals (lib.versionOlder release_version "16") [
+      (fetchpatch {
+        name = "delete-MACHMODE_H.patch";
+        url = "https://github.com/gcc-mirror/gcc/commit/493aae4b034d62054d5e7e54dc06cd9a8be54e29.diff";
+        hash = "sha256-oEk0lnI96RlpALWpb7J+GnrtgQsFVqDO57I/zjiqqTk=";
+      })
+      (fetchpatch {
+        name = "custom-threading-model.patch";
+        url = "https://github.com/gcc-mirror/gcc/commit/e5d853bbe9b05d6a00d98ad236f01937303e40c4.diff";
+        hash = "sha256-92LIttIXdh12/lRhivb2JTPpqUmGBRn+uKmR5pzuveo=";
+        includes = [
+          "config/*"
+          "libgcc/configure.ac"
+        ];
+      })
+      (fetchpatch {
+        name = "no-pie-cflags.patch";
+        url = "https://github.com/gcc-mirror/gcc/commit/77144dd3b6736e0166156bb509590d924375a4f1.diff";
+        hash = "sha256-QlxlTkWAK1dB7JiU5wz2iOW24gj3bFaeBpwb90oWwns=";
+        includes = [
+          "gcc/Makefile.in"
+          "gcc/configure.ac"
+          "libgcc/Makefile.in"
+          "libgcc/configure.ac"
+        ];
+      })
+      (fetchpatch {
+        name = "no-target-system-root.patch";
+        url = "https://github.com/gcc-mirror/gcc/commit/9947930b7ae923010c5061fd8fa6b1ec4f22f161.diff";
+        hash = "sha256-BZmpHpJuuyDmQMwpQhSgCZO0Rg7kXt8rTiJAT+e0sUw=";
+      })
+    ]
+    # Not upstream anywhere yet.
+    ++ [
+      (fetchpatch {
+        name = "regular-libdir-includedir.patch";
+        url = "https://inbox.sourceware.org/gcc-patches/20250717174911.1536129-1-git@JohnEricson.me/raw";
+        hash = "sha256-Cn7rvg1FI7H/26GzSe4pv5VW/gvwbwGqivAqEeawkwk=";
+      })
+      (getVersionFile "libgcc/force-regular-dirs.patch")
+    ];
 
   autoreconfFlags = "--install --force --verbose . libgcc";
 
diff --git a/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix b/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix
index 45bc1b47e226..8147d3c44aa2 100644
--- a/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix
@@ -101,36 +101,40 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  patches = [
-    (fetchpatch {
-      name = "custom-threading-model.patch";
-      url = "https://github.com/gcc-mirror/gcc/commit/e5d853bbe9b05d6a00d98ad236f01937303e40c4.diff";
-      hash = "sha256-f0XAim3uzHnUx5lm/xO00IqBHu4YUEHF2WY+c0yCF6Y=";
-      includes = [
-        "config/*"
-        "libstdc++-v3/acinclude.m4"
-      ];
-    })
-    (getVersionFile "libstdcxx/force-regular-dirs.patch")
-
-    # From the posting to gcc-patches, which covers every component that links
-    # libbacktrace. Take only this component's non-generated files: the
-    # generated ones are rebuilt by `autoreconfHook269` below, against a GCC
-    # slightly different from the one the patch was made against.
-    (fetchpatch {
-      name = "system-libbacktrace.patch";
-      url = "https://inbox.sourceware.org/gcc-patches/20260814013206.3818461-1-git@JohnEricson.me/raw";
-      includes = [
-        "config/libbacktrace.m4"
-        "libstdc++-v3/acinclude.m4"
-        "libstdc++-v3/src/Makefile.am"
-        "libstdc++-v3/src/c++23/Makefile.am"
-        "libstdc++-v3/src/c++23/stacktrace.cc"
-        "libstdc++-v3/src/experimental/Makefile.am"
-      ];
-      hash = "sha256-qcs5N+KgBs2FScqGUZRYbAKkI2oDnm+G/ZN9RCAgZpw=";
-    })
-  ];
+  patches =
+    # A backport of a commit that is in the GCC 16 release branch already.
+    lib.optionals (lib.versionOlder release_version "16") [
+      (fetchpatch {
+        name = "custom-threading-model.patch";
+        url = "https://github.com/gcc-mirror/gcc/commit/e5d853bbe9b05d6a00d98ad236f01937303e40c4.diff";
+        hash = "sha256-f0XAim3uzHnUx5lm/xO00IqBHu4YUEHF2WY+c0yCF6Y=";
+        includes = [
+          "config/*"
+          "libstdc++-v3/acinclude.m4"
+        ];
+      })
+    ]
+    ++ [
+      (getVersionFile "libstdcxx/force-regular-dirs.patch")
+
+      # From the posting to gcc-patches, which covers every component that links
+      # libbacktrace. Take only this component's non-generated files: the
+      # generated ones are rebuilt by `autoreconfHook269` below, against a GCC
+      # slightly different from the one the patch was made against.
+      (fetchpatch {
+        name = "system-libbacktrace.patch";
+        url = "https://inbox.sourceware.org/gcc-patches/20260814013206.3818461-1-git@JohnEricson.me/raw";
+        includes = [
+          "config/libbacktrace.m4"
+          "libstdc++-v3/acinclude.m4"
+          "libstdc++-v3/src/Makefile.am"
+          "libstdc++-v3/src/c++23/Makefile.am"
+          "libstdc++-v3/src/c++23/stacktrace.cc"
+          "libstdc++-v3/src/experimental/Makefile.am"
+        ];
+        hash = "sha256-qcs5N+KgBs2FScqGUZRYbAKkI2oDnm+G/ZN9RCAgZpw=";
+      })
+    ];
 
   postUnpack = ''
     mkdir -p ./build
