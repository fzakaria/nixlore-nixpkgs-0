From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] orca: Use master
Date: Sun, 12 Jul 2026 19:43:40 +0000
Message-ID: <541162.patch.43d1186551a9@nixpkgs.nixlore.dev>
In-Reply-To: <541162@nixpkgs.nixlore.dev>
References: <541162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541162/commits/43d1186551a96a7b7ad627b22375160c17f13ee7
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca/fix-paths.patch | 13 +++++++
 pkgs/by-name/or/orca/package.nix     | 56 +++-------------------------
 2 files changed, 19 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/or/orca/fix-paths.patch b/pkgs/by-name/or/orca/fix-paths.patch
index 1e7fc2a4a00a..84876969b620 100644
--- a/pkgs/by-name/or/orca/fix-paths.patch
+++ b/pkgs/by-name/or/orca/fix-paths.patch
@@ -73,3 +73,16 @@ index 3c6c917cb..5d714f2a5 100644
                  stdin=subprocess.PIPE,
                  stdout=None,
                  stderr=None,
+diff --git a/tests/integration_test_wrapper.py.in b/tests/integration_test_wrapper.py.in
+index 576a1d4f3..d117076a5 100644
+--- a/tests/integration_test_wrapper.py.in
++++ b/tests/integration_test_wrapper.py.in
+@@ -16,7 +16,7 @@ from typing import NoReturn
+ _SKIP_EXIT = 77
+ # Prefer this prefix's AT-SPI.
+ _ATSPI_DIRECTORIES = (
+-    os.path.join("@prefix@", "libexec"),
++    os.path.join("@at_spi2_core@", "libexec"),
+     os.path.join("@prefix@", "lib", "at-spi2-core"),
+     "/usr/libexec",
+     "/usr/lib/at-spi2-core",
diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
index 4b738cb46d0d..a2a7c926349e 100644
--- a/pkgs/by-name/or/orca/package.nix
+++ b/pkgs/by-name/or/orca/package.nix
@@ -34,54 +34,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pyproject = false;
 
-  src = fetchurl {
-    url = "mirror://gnome/sources/orca/${lib.versions.major finalAttrs.version}/orca-${finalAttrs.version}.tar.xz";
-    hash = "sha256-BxRCHN6OxLr0fxjktKErTlxKPP47FhVp4HD+A3cT/QQ=";
-  };
+  src = /home/jtojnar/Projects/orca;
 
   patches = [
-    # Avoid running `cat` and `grep` subshells.
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/orca/-/commit/8f47283da2da7a7d34e769d9c129152decf632cb.patch";
-      hash = "sha256-ts/ZCgEaTrnmMM1cUFJB2rDW9icMoi4jV34psD0IDCc=";
-    })
-
-    # Required for fix-paths.patch to apply.
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/orca/-/commit/a7b10302b9ff9145a98cb3626f2488d15c558d3e.patch";
-      hash = "sha256-lacy9vIyM3n84s+tbYvAUBKWCT+4nlI9uPVl7UPVS74=";
-      includes = [
-        "src/orca/orca_modifier_manager.py"
-      ];
-    })
-
-    # Fix tests on Python < 3.15
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/orca/-/commit/6c18ba002c6fac3fb80a10791b0daab6ea85f072.patch";
-      hash = "sha256-jTwVN0hPkead7PiVo/KEUrP04XU/05LXnXutvVmyecc=";
-      excludes = [
-        # These do not apply, fixed in fix-mock-typing.patch
-        "src/orca/ax_event_synthesizer.py"
-        "tests/unit_tests/test_flat_review_presenter.py"
-      ];
-    })
-
-    # Fix more tests on Python < 3.15
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/orca/-/commit/0a1271f0d6ed6f6d73d41b227a9f6d84d994c154.patch";
-      hash = "sha256-ry8fmzUjtHR8/0UpB/zXuv6RYDS8z6fWRdb9eci6nLY=";
-      includes = [
-        "src/orca/sound.py"
-      ];
-    })
-
-    # Fix more tests on Python < 3.15
-    # https://gitlab.gnome.org/GNOME/orca/-/work_items/729
-    ./fix-mock-typing.patch
-
     (replaceVars ./fix-paths.patch {
       pgrep = "${procps}/bin/pgrep";
       xkbcomp = "${xkbcomp}/bin/xkbcomp";
+      at_spi2_core = at-spi2-core;
+      prefix = null;
     })
   ];
 
@@ -139,13 +99,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pytest-mock
   ];
 
-  postPatch = ''
-    # Disable broken tests
-    substituteInPlace tests/meson.build \
-      --replace-fail "  'unit_tests/test_preferences_grid_base.py'," "" \
-      --replace-fail "  'unit_tests/test_braille_presenter.py'," "" \
-      --replace-fail "  'unit_tests/test_profile_manager.py'," ""
-  '';
+  mesonFlags = [
+    "-Dmathcat=false"
+  ];
 
   # Help GI find typelibs during Meson's configure step in cross builds
   preConfigure = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
