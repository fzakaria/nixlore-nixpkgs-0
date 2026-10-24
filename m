From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: fail on excluded transitive imports
Date: Sat, 24 Oct 2026 22:00:05 +0000
Message-ID: <578530.patch.9b9ad1b47caf@nixpkgs.nixlore.dev>
In-Reply-To: <578530@nixpkgs.nixlore.dev>
References: <578530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578530/commits/9b9ad1b47cafd6c6951fea29ec2f1bd8dda43935
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildGoDir` skipped a package if a line of the `go install` output
said "no Go files" or "build constraints exclude all Go files". A
transitive import with no Go files for the host platform also gives
such a line, thus the build succeeded without the binary of the
package.

Now the builder skips a package only if the message names the
directory of the package.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 doc/languages-frameworks/go.section.md         |  2 ++
 pkgs/build-support/go/module.nix               | 12 +++++++++++-
 .../skip-excluded-package/excluded/excluded.go |  3 +++
 .../go/tests/skip-excluded-package/go.mod      |  3 +++
 .../go/tests/skip-excluded-package/main.go     |  3 +++
 .../go/tests/skip-excluded-package/package.nix | 18 ++++++++++++++++++
 .../transitive-excluded-import/dep/dep.go      |  3 +++
 .../go/tests/transitive-excluded-import/go.mod |  3 +++
 .../tests/transitive-excluded-import/main.go   |  5 +++++
 .../transitive-excluded-import/package.nix     | 17 +++++++++++++++++
 10 files changed, 68 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/go/tests/skip-excluded-package/excluded/excluded.go
 create mode 100644 pkgs/build-support/go/tests/skip-excluded-package/go.mod
 create mode 100644 pkgs/build-support/go/tests/skip-excluded-package/main.go
 create mode 100644 pkgs/build-support/go/tests/skip-excluded-package/package.nix
 create mode 100644 pkgs/build-support/go/tests/transitive-excluded-import/dep/dep.go
 create mode 100644 pkgs/build-support/go/tests/transitive-excluded-import/go.mod
 create mode 100644 pkgs/build-support/go/tests/transitive-excluded-import/main.go
 create mode 100644 pkgs/build-support/go/tests/transitive-excluded-import/package.nix

diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
index 565884597553..5de469930ee2 100644
--- a/doc/languages-frameworks/go.section.md
+++ b/doc/languages-frameworks/go.section.md
@@ -158,6 +158,8 @@ If set to `true`, removes the pre-existing vendor directory. This should only be
 ### `subPackages` {#var-go-subPackages}
 
 Specified as a string or list of strings. Limits the builder from building child packages that have not been listed. If `subPackages` is not specified, all child packages will be built.
+The builder skips a child package that has no Go files for the host platform.
+The build fails if a child package imports a package that has no Go files for the host platform.
 
 Many Go projects keep the main package in a `cmd` directory.
 Following example could be used to only build the example-cli and example-server binaries:
diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index bbe918684a0f..6d35e5850dbb 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -307,7 +307,17 @@ lib.extendMkDerivation {
 
                 local OUT
                 if ! OUT="$(go $cmd "''${flags[@]}" $dir 2>&1)"; then
-                  if ! echo "$OUT" | grep -qE '(no( buildable| non-test)?|build constraints exclude all) Go (source )?files'; then
+                  # `getGoDirs` gives all directories that have a `.go` file.
+                  # Some of these have no Go files to build on this platform,
+                  # for example only `_windows.go` or `_test.go` files. Then
+                  # `go build` fails with "... Go files in <directory>".
+                  # Skip `$dir` only if <directory> is `$dir`. If it is a
+                  # transitive import, the package cannot build, thus fail.
+                  local absDir
+                  absDir="$(cd "$dir" 2>/dev/null && pwd)"
+                  if ! echo "$OUT" \
+                    | sed -nE 's/.*(no( buildable| non-test)?|build constraints exclude all) Go (source )?files in //p' \
+                    | grep -qxF "$absDir"; then
                     echo "$OUT" >&2
                     return 1
                   fi
diff --git a/pkgs/build-support/go/tests/skip-excluded-package/excluded/excluded.go b/pkgs/build-support/go/tests/skip-excluded-package/excluded/excluded.go
new file mode 100644
index 000000000000..fc8f989e5e71
--- /dev/null
+++ b/pkgs/build-support/go/tests/skip-excluded-package/excluded/excluded.go
@@ -0,0 +1,3 @@
+//go:build ignore
+
+package excluded
diff --git a/pkgs/build-support/go/tests/skip-excluded-package/go.mod b/pkgs/build-support/go/tests/skip-excluded-package/go.mod
new file mode 100644
index 000000000000..71bb93481a62
--- /dev/null
+++ b/pkgs/build-support/go/tests/skip-excluded-package/go.mod
@@ -0,0 +1,3 @@
+module skip-excluded-package
+
+go 1.22
diff --git a/pkgs/build-support/go/tests/skip-excluded-package/main.go b/pkgs/build-support/go/tests/skip-excluded-package/main.go
new file mode 100644
index 000000000000..38dd16da61ac
--- /dev/null
+++ b/pkgs/build-support/go/tests/skip-excluded-package/main.go
@@ -0,0 +1,3 @@
+package main
+
+func main() {}
diff --git a/pkgs/build-support/go/tests/skip-excluded-package/package.nix b/pkgs/build-support/go/tests/skip-excluded-package/package.nix
new file mode 100644
index 000000000000..b5206c5663b3
--- /dev/null
+++ b/pkgs/build-support/go/tests/skip-excluded-package/package.nix
@@ -0,0 +1,18 @@
+{
+  buildGoModule,
+  runCommand,
+}:
+
+let
+  testPackage = buildGoModule {
+    name = "skip-excluded-package";
+    src = ./.;
+    vendorHash = null;
+  };
+in
+
+# `excluded` has no Go files for this platform, thus the build skips it.
+runCommand "skip-excluded-package-check" { passthru = { inherit testPackage; }; } ''
+  [ -x ${testPackage}/bin/skip-excluded-package ]
+  touch $out
+''
diff --git a/pkgs/build-support/go/tests/transitive-excluded-import/dep/dep.go b/pkgs/build-support/go/tests/transitive-excluded-import/dep/dep.go
new file mode 100644
index 000000000000..559075e20c81
--- /dev/null
+++ b/pkgs/build-support/go/tests/transitive-excluded-import/dep/dep.go
@@ -0,0 +1,3 @@
+//go:build ignore
+
+package dep
diff --git a/pkgs/build-support/go/tests/transitive-excluded-import/go.mod b/pkgs/build-support/go/tests/transitive-excluded-import/go.mod
new file mode 100644
index 000000000000..ffe7468d910e
--- /dev/null
+++ b/pkgs/build-support/go/tests/transitive-excluded-import/go.mod
@@ -0,0 +1,3 @@
+module transitive-excluded-import
+
+go 1.22
diff --git a/pkgs/build-support/go/tests/transitive-excluded-import/main.go b/pkgs/build-support/go/tests/transitive-excluded-import/main.go
new file mode 100644
index 000000000000..35f8c7cbed13
--- /dev/null
+++ b/pkgs/build-support/go/tests/transitive-excluded-import/main.go
@@ -0,0 +1,5 @@
+package main
+
+import _ "transitive-excluded-import/dep"
+
+func main() {}
diff --git a/pkgs/build-support/go/tests/transitive-excluded-import/package.nix b/pkgs/build-support/go/tests/transitive-excluded-import/package.nix
new file mode 100644
index 000000000000..26e7b65cbe09
--- /dev/null
+++ b/pkgs/build-support/go/tests/transitive-excluded-import/package.nix
@@ -0,0 +1,17 @@
+{
+  buildGoModule,
+  testers,
+}:
+
+# The main package imports `dep`, which has no Go files for this platform.
+# The build must fail, and must not skip the main package.
+testers.testBuildFailure' {
+  drv = buildGoModule {
+    name = "transitive-excluded-import";
+    src = ./.;
+    vendorHash = null;
+  };
+  expectedBuilderLogEntries = [
+    "imports transitive-excluded-import/dep: build constraints exclude all Go files in"
+  ];
+}
