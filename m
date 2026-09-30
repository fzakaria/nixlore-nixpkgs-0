From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] openjdk: Refactor how patches get built
Date: Wed, 30 Sep 2026 17:19:04 +0000
Message-ID: <568738.patch.e1107b4eebf7@nixpkgs.nixlore.dev>
In-Reply-To: <568738@nixpkgs.nixlore.dev>
References: <568738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738/commits/e1107b4eebf74c2143f159419e681e3a05ba5070
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactors out the patchset into its own file, with logic encoded.
Heavily based off of the LLVM functions doing the same, but with changes
that make sense for OpenJDK instead. Also refactors out a few of the
generic version comparison functions, as they will make it easier to
encode logic in the future.
---
 .../development/compilers/openjdk/generic.nix | 156 +++++++-----------
 .../development/compilers/openjdk/patches.nix | 141 ++++++++++++++++
 2 files changed, 200 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/development/compilers/openjdk/patches.nix

diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 8de868bb664b..44dc405aa450 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -97,11 +97,58 @@ let
     featureVersionPrefix = tagPrefix + featureVersion;
   };
 
-  atLeast11 = lib.versionAtLeast featureVersion "11";
-  atLeast17 = lib.versionAtLeast featureVersion "17";
-  atLeast21 = lib.versionAtLeast featureVersion "21";
-  atLeast23 = lib.versionAtLeast featureVersion "23";
-  atLeast25 = lib.versionAtLeast featureVersion "25";
+  # Version comparison functions since we check for versions so often
+  atLeast = lib.versionAtLeast featureVersion;
+  is = major: featureVersion == major;
+  # If a JDK version is between two versions, i.e `between "8" "11"` to match versions between 8 and 11.
+  # Note this is inclusive at low end and exclusive at top end, so 8 would match the above example, but 11 will not.
+  between = old: new: (atLeast old) && (lib.versionOlder featureVersion new);
+
+  atLeast11 = atLeast "11";
+  atLeast17 = atLeast "17";
+  atLeast21 = atLeast "21";
+  atLeast23 = atLeast "23";
+  atLeast25 = atLeast "25";
+
+  allPatches = import ./patches.nix { inherit fetchurl fetchpatch; };
+
+  # Checks if a single patch object is applicable to the featureVersion being called.
+  isPatchApplicable =
+    patch:
+    let
+      a = patch.atLeast or "0";
+      # If this doesn't exist, return a number we assume JDK featureVersions will never reach
+      b = patch.before or "9999";
+    in
+    if patch ? only then (is patch.only) else (between a b);
+
+  # Filters all patches in a patchset(list of patch attrs) to find ones applicable to this version
+  findApplicable =
+    name: patchSet:
+    let
+      # Returns a single patch matching this predicate
+      patch = builtins.filter isPatchApplicable patchSet;
+    in
+    # If no patches, return an empty list.
+    # If there is a patch, construct it from the path and patch name, or function if available.
+    if patch == [ ] then
+      [ ]
+    else
+      let
+        # We only expect a single patch.
+        # Warn if there's more than one patch, as we only expect one from every patchset.
+        p = lib.warnIf (builtins.length patch > 1) "multiple applicable versions of patch '${name}'" (
+          builtins.head patch
+        );
+      in
+      [
+        (p.func or /${p.path}/patches/${name})
+      ];
+
+  # `patches` builder
+  # Does not encode any logic for `headless` or `enableGtk` so any patches relying on that
+  # should concat to this list below instead
+  patchesForVersion = lib.concatAttrValues (builtins.mapAttrs findApplicable allPatches);
 
   tagPrefix = if atLeast11 then "jdk-" else "jdk";
   version = lib.removePrefix "refs/tags/${tagPrefix}" source.src.rev;
@@ -143,98 +190,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   inherit (source) src;
 
-  patches = [
-    (
-      if atLeast25 then
-        ./25/patches/fix-java-home-jdk25.patch
-      else if atLeast21 then
-        ./21/patches/fix-java-home-jdk21.patch
-      else if atLeast11 then
-        ./11/patches/fix-java-home-jdk10.patch
-      else
-        ./8/patches/fix-java-home-jdk8.patch
-    )
-    (
-      if atLeast25 then
-        ./25/patches/read-truststore-from-env-jdk25.patch
-      else if atLeast11 then
-        ./11/patches/read-truststore-from-env-jdk10.patch
-      else
-        ./8/patches/read-truststore-from-env-jdk8.patch
-    )
-  ]
-  ++ lib.optionals (!atLeast23) [
-    (
-      if atLeast11 then
-        ./11/patches/currency-date-range-jdk10.patch
-      else
-        ./8/patches/currency-date-range-jdk8.patch
-    )
-  ]
-  ++ lib.optionals atLeast11 [
-    (
-      if atLeast17 then
-        ./17/patches/increase-javadoc-heap-jdk13.patch
-      else
-        ./11/patches/increase-javadoc-heap.patch
-    )
-  ]
-  ++ lib.optionals atLeast17 [
-    (
-      if atLeast21 then
-        ./21/patches/ignore-LegalNoticeFilePlugin-jdk18.patch
-      else
-        ./17/patches/ignore-LegalNoticeFilePlugin-jdk17.patch
-    )
-  ]
-  ++ lib.optionals (!atLeast21) [
-    (
-      if atLeast17 then
-        ./17/patches/fix-library-path-jdk17.patch
-      else if atLeast11 then
-        ./11/patches/fix-library-path-jdk11.patch
-      else
-        ./8/patches/fix-library-path-jdk8.patch
-    )
-  ]
-  ++ lib.optionals (atLeast17 && !atLeast23) [
-    # -Wformat etc. are stricter in newer gccs, per
-    # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=79677
-    # so grab the work-around from
-    # https://src.fedoraproject.org/rpms/java-openjdk/pull-request/24
-    (fetchurl {
-      url = "https://src.fedoraproject.org/rpms/java-openjdk/raw/06c001c7d87f2e9fe4fedeef2d993bcd5d7afa2a/f/rh1673833-remove_removal_of_wformat_during_test_compilation.patch";
-      sha256 = "082lmc30x64x583vqq00c8y0wqih3y4r0mp1c4bqq36l22qv6b6r";
-    })
-  ]
-  ++ lib.optionals (featureVersion == "17") [
-    # Patch borrowed from Alpine to fix build errors with musl libc and recent gcc.
-    # This is applied anywhere to prevent patchrot.
-    (fetchurl {
-      url = "https://git.alpinelinux.org/aports/plain/community/openjdk17/FixNullPtrCast.patch?id=41e78a067953e0b13d062d632bae6c4f8028d91c";
-      sha256 = "sha256-LzmSew51+DyqqGyyMw2fbXeBluCiCYsS1nCjt9hX6zo=";
-    })
-  ]
-  ++ lib.optionals (atLeast11 && !atLeast25) [
-    # Fix build for gnumake-4.4.1:
-    #   https://github.com/openjdk/jdk/pull/12992
-    (fetchpatch {
-      name = "gnumake-4.4.1";
-      url = "https://github.com/openjdk/jdk/commit/9341d135b855cc208d48e47d30cd90aafa354c36.patch";
-      hash = "sha256-Qcm3ZmGCOYLZcskNjj7DYR85R4v07vYvvavrVOYL8vg=";
-    })
-  ]
-  ++ lib.optionals atLeast25 [
-    ./25/patches/make-4.4.1.patch
-  ]
-  ++ lib.optionals (!headless && enableGtk) [
-    (
-      if atLeast17 then ./17/patches/swing-use-gtk-jdk13.patch else ./11/patches/swing-use-gtk-jdk10.patch
-    )
-  ]
-  ++ lib.optionals (featureVersion == "11") [
-    ./11/patches/fix-oopdesc-ptr-alignment-ub.patch
-  ];
+  patches =
+    patchesForVersion
+    ++ lib.optionals (!headless && enableGtk) [
+      (
+        if atLeast17 then ./17/patches/swing-use-gtk-jdk13.patch else ./11/patches/swing-use-gtk-jdk10.patch
+      )
+    ];
 
   strictDeps = true;
 
diff --git a/pkgs/development/compilers/openjdk/patches.nix b/pkgs/development/compilers/openjdk/patches.nix
new file mode 100644
index 000000000000..e8b9884fa59f
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/patches.nix
@@ -0,0 +1,141 @@
+{ fetchurl, fetchpatch }:
+# JDK Patchsets
+# Each attrset is the name of a patch, with a list of patch attrs
+# Any version that does not match a patchset constraint will not have a patch applied.
+# Each patch attr has the following values:
+# # EITHER:
+# # path: The path to the directory where the patch is found
+# # func: A fetchpatch call to fetch the patch. Available so not everything has to be vendored.
+# # AND
+# # EITHER:
+# # `only`: Specifies this patch only applies to that major version
+# # OR(must have one or both)
+# # `atLeast`: The patch is only applied to this version and higher(INCLUSIVE, so "8" includes 8)
+# # `before`: The patch applies to versions before this number(EXCLUSIVE, so "8" is versions before 8)
+{
+  "fix-java-home.patch" = [
+    {
+      atLeast = "25";
+      path = ./25;
+    }
+    {
+      atLeast = "21";
+      before = "25";
+      path = ./21;
+    }
+    {
+      atLeast = "11";
+      before = "21";
+      path = ./11;
+    }
+    {
+      atLeast = "8";
+      before = "11";
+      path = ./8;
+    }
+  ];
+  "read-truststore-from-env.patch" = [
+    {
+      atLeast = "25";
+      path = ./25;
+    }
+    {
+      atLeast = "11";
+      before = "25";
+      path = ./11;
+    }
+    {
+      before = "11";
+      path = ./8;
+    }
+  ];
+  "currency-date-range.patch" = [
+    {
+      atLeast = "11";
+      before = "23";
+      path = ./11;
+    }
+    {
+      before = "11";
+      path = ./8;
+    }
+  ];
+  "increase-javadoc-heap.patch" = [
+    {
+      atLeast = "17";
+      path = ./17;
+    }
+    {
+      atLeast = "11";
+      before = "17";
+      path = ./11;
+    }
+  ];
+  "ignore-LegalNoticeFilePlugin.patch" = [
+    {
+      atLeast = "21";
+      path = ./21;
+    }
+    {
+      atLeast = "17";
+      before = "21";
+      path = ./17;
+    }
+  ];
+  "fix-library-path.patch" = [
+    {
+      atLeast = "17";
+      before = "21";
+      path = ./17;
+    }
+    {
+      atLeast = "11";
+      before = "17";
+      path = ./11;
+    }
+    {
+      before = "11";
+      path = ./8;
+    }
+  ];
+  "wformat-fix.patch" = [
+    {
+      atLeast = "17";
+      before = "22";
+      func = fetchurl {
+        url = "https://src.fedoraproject.org/rpms/java-openjdk/raw/06c001c7d87f2e9fe4fedeef2d993bcd5d7afa2a/f/rh1673833-remove_removal_of_wformat_during_test_compilation.patch";
+        sha256 = "082lmc30x64x583vqq00c8y0wqih3y4r0mp1c4bqq36l22qv6b6r";
+      };
+    }
+  ];
+  "fix-nullptr-cast.patch" = [
+    {
+      only = "17";
+      func = fetchurl {
+        url = "https://git.alpinelinux.org/aports/plain/community/openjdk17/FixNullPtrCast.patch?id=41e78a067953e0b13d062d632bae6c4f8028d91c";
+        sha256 = "sha256-LzmSew51+DyqqGyyMw2fbXeBluCiCYsS1nCjt9hX6zo=";
+      };
+    }
+  ];
+  "gnumake-4.4-fix.patch" = [
+    {
+      atLeast = "25";
+      path = ./25;
+    }
+    {
+      atLeast = "11";
+      before = "25";
+      func = fetchpatch {
+        name = "gnumake-4.4.1";
+        url = "https://github.com/openjdk/jdk/commit/9341d135b855cc208d48e47d30cd90aafa354c36.patch";
+        hash = "sha256-Qcm3ZmGCOYLZcskNjj7DYR85R4v07vYvvavrVOYL8vg=";
+      };
+    }
+  ];
+  "fix-oopdesc-ptr-alignment-ub.patch" = [
+    {
+      only = "11";
+      path = ./11;
+    }
+  ];
+}
