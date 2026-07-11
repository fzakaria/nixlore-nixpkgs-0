From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildPythonPackage: make passthru.disabled reference `finalAttrs ? meta.problems.unsupportedPython`
Date: Sat, 11 Jul 2026 11:36:54 +0000
Message-ID: <540720.patch.8d4947042181@nixpkgs.nixlore.dev>
In-Reply-To: <540720@nixpkgs.nixlore.dev>
References: <540720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540720/commits/8d4947042181099c7f4867fd94101fe40523726c
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md    | 44 +++++++++++++++++++
 doc/release-notes/rl-2611.section.md          |  6 +++
 .../python/mk-python-derivation.nix           |  4 +-
 3 files changed, 52 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index e078e8dce9e8..523f2bb063fe 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -198,6 +198,50 @@ following are specific to `buildPythonPackage`:
   })
   ```
 
+  One can also choose to mark a package with `meta.problems.unsupportedPython` providing a custom `message` and optional `urls`:
+
+  ```nix
+  {
+    lib,
+    python,
+    pythonAtLeast,
+    buildPythonPackage,
+    fetchFromGitHub,
+    setuptools,
+  }:
+  buildPythonPackage (finalAttrs: {
+    pname = "coconut";
+    version = "3.1.2";
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "evhub";
+      repo = "coconut";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-Vd6ZY3PlbPOy63/0/0YJ1U2PpsVdctOoInyKftj//cM=";
+    };
+
+    build-system = [
+      setuptools
+    ];
+
+    meta = {
+      homepage = "http://coconut-lang.org/";
+      problems.unsupportedPython = lib.optionalAttrs (pythonAtLeast "3.13") {
+        message = lib.removePrefix (python.libPrefix + "-") finalAttrs.name + " requires Python <3.13";
+        urls = [
+          "https://github.com/evhub/coconut/issues/873"
+        ];
+      };
+    };
+  })
+  ```
+
+  ::: {.note}
+  Referencing `<pkg>.disabled` or `finalAtts.disabled` for Python packages are deprecated.
+  Use `<pkg> ? meta.problems.unsupportedPython` instead (the same goes with `finalAttrs`).
+  :::
+
 * `dontWrapPythonPrograms ? false`: Skip wrapping of Python programs.
 * `permitUserSite ? false`: Skip setting the `PYTHONNOUSERSITE` environment
   variable in wrapped programs.
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ce3330d0b967..610b3b0f8e6f 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -107,6 +107,12 @@
 - `nim1` and respective aliases have been removed due to entering EOL; please migrate to `nim` or `nim-unwrapped` (nim 2).
 - `nim-2_0` & `nim-2_2` and respective aliases have been removed; please migrate to `nim` or `nim-unwrapped` (nim 2.2.10).
 
+- `buildPythonPackage` and `buildPythonApplication` now uses `meta.problems.unsupportedPython` to mark Python packages with unsupported Python interpreters.
+  - The `disabled` argument automatically converts to `meta.problems.unsupportedPython` with the default message.
+  - Overriding the `passthru.disabled` attribute no longer affects such marks.
+  - `<pkg> ? meta.problems.unsupportedPython` is now the canonical way to identify if the package uses an incompatible Python interpreter.
+    The `passthru.disabled` attribute is deprecated and will be removed in future releases.
+
 - `vimacs` has been removed, as it has not been maintained in 10 years and was built for an old version of vim (6.0).
 
 ## Other Notable Changes {#sec-nixpkgs-release-26.11-notable-changes}
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index a697c82d71a0..76ade5f96d93 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -417,7 +417,7 @@ lib.extendMkDerivation {
           optional-dependencies
           ;
 
-        disabled = meta ? problems.unsupportedPython || disabled;
+        disabled = finalAttrs ? meta.problems.unsupportedPython;
 
         updateScript = nix-update-script { };
         # __stdenvPythonCompat[Pos] attributes are here for overrideStdenvCompat in `python-packages-base.nix` to work.
@@ -438,7 +438,7 @@ lib.extendMkDerivation {
       // {
         problems =
           let
-            disabled' = meta ? problems.unsupportedPython || finalAttrs.disabled;
+            disabled' = meta ? problems.unsupportedPython || disabled;
           in
           meta.problems or { }
           // {
