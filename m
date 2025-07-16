From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/34] makeGCOVReport: move to by-name
Date: Wed, 16 Jul 2025 20:24:42 +0000
Message-ID: <425903.patch.279431c62115@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/279431c621150afa46d24e5f8dd76bf405e61a0b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../make-coverage-analysis-report.sh          | 25 -------------------
 pkgs/by-name/ma/makeGCOVReport/hook.sh        | 25 +++++++++++++++++++
 pkgs/by-name/ma/makeGCOVReport/package.nix    | 12 +++++++++
 pkgs/top-level/all-packages.nix               |  8 ------
 4 files changed, 37 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/make-coverage-analysis-report.sh
 create mode 100644 pkgs/by-name/ma/makeGCOVReport/hook.sh
 create mode 100644 pkgs/by-name/ma/makeGCOVReport/package.nix

diff --git a/pkgs/build-support/setup-hooks/make-coverage-analysis-report.sh b/pkgs/build-support/setup-hooks/make-coverage-analysis-report.sh
deleted file mode 100644
index d6a03019dc51..000000000000
--- a/pkgs/build-support/setup-hooks/make-coverage-analysis-report.sh
+++ /dev/null
@@ -1,25 +0,0 @@
-appendToVar postPhases coverageReportPhase
-
-coverageReportPhase() {
-    lcov --directory . --capture --output-file app.info
-    set -o noglob
-    lcov --remove app.info ${lcovFilter:-"/nix/store/*"} > app2.info
-    set +o noglob
-    mv app2.info app.info
-
-    mkdir -p $out/coverage
-    genhtml app.info $lcovExtraTraceFiles -o $out/coverage > log
-
-    # Grab the overall coverage percentage so that Hydra can plot it over time.
-    mkdir -p $out/nix-support
-    lineCoverage="$(sed 's/.*lines\.*: \([0-9\.]\+\)%.*/\1/; t ; d' log)"
-    functionCoverage="$(sed 's/.*functions\.*: \([0-9\.]\+\)%.*/\1/; t ; d' log)"
-    if [ -z "$lineCoverage" -o -z "$functionCoverage" ]; then
-        echo "failed to get coverage statistics"
-        exit 1
-    fi
-    echo "lineCoverage $lineCoverage %" >> $out/nix-support/hydra-metrics
-    echo "functionCoverage $functionCoverage %" >> $out/nix-support/hydra-metrics
-
-    echo "report coverage $out/coverage" >> $out/nix-support/hydra-build-products
-}
diff --git a/pkgs/by-name/ma/makeGCOVReport/hook.sh b/pkgs/by-name/ma/makeGCOVReport/hook.sh
new file mode 100644
index 000000000000..d6a03019dc51
--- /dev/null
+++ b/pkgs/by-name/ma/makeGCOVReport/hook.sh
@@ -0,0 +1,25 @@
+appendToVar postPhases coverageReportPhase
+
+coverageReportPhase() {
+    lcov --directory . --capture --output-file app.info
+    set -o noglob
+    lcov --remove app.info ${lcovFilter:-"/nix/store/*"} > app2.info
+    set +o noglob
+    mv app2.info app.info
+
+    mkdir -p $out/coverage
+    genhtml app.info $lcovExtraTraceFiles -o $out/coverage > log
+
+    # Grab the overall coverage percentage so that Hydra can plot it over time.
+    mkdir -p $out/nix-support
+    lineCoverage="$(sed 's/.*lines\.*: \([0-9\.]\+\)%.*/\1/; t ; d' log)"
+    functionCoverage="$(sed 's/.*functions\.*: \([0-9\.]\+\)%.*/\1/; t ; d' log)"
+    if [ -z "$lineCoverage" -o -z "$functionCoverage" ]; then
+        echo "failed to get coverage statistics"
+        exit 1
+    fi
+    echo "lineCoverage $lineCoverage %" >> $out/nix-support/hydra-metrics
+    echo "functionCoverage $functionCoverage %" >> $out/nix-support/hydra-metrics
+
+    echo "report coverage $out/coverage" >> $out/nix-support/hydra-build-products
+}
diff --git a/pkgs/by-name/ma/makeGCOVReport/package.nix b/pkgs/by-name/ma/makeGCOVReport/package.nix
new file mode 100644
index 000000000000..3487305ea595
--- /dev/null
+++ b/pkgs/by-name/ma/makeGCOVReport/package.nix
@@ -0,0 +1,12 @@
+{
+  makeSetupHook,
+  lcov,
+  enableGCOVInstrumentation,
+}:
+makeSetupHook {
+  name = "make-gcov-report-hook";
+  propagatedBuildInputs = [
+    lcov
+    enableGCOVInstrumentation
+  ];
+} ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a82c7a8a4308..c3a862ae6a65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -796,14 +796,6 @@ with pkgs;
 
   writeDarwinBundle = callPackage ../build-support/make-darwin-bundle/write-darwin-bundle.nix { };
 
-  makeGCOVReport = makeSetupHook {
-    name = "make-gcov-report-hook";
-    propagatedBuildInputs = [
-      lcov
-      enableGCOVInstrumentation
-    ];
-  } ../build-support/setup-hooks/make-coverage-analysis-report.sh;
-
   makeHardcodeGsettingsPatch = callPackage ../build-support/make-hardcode-gsettings-patch { };
 
   # intended to be used like nix-build -E 'with import <nixpkgs> { }; enableDebugging fooPackage'
