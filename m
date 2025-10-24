From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nixos-rebuild-ng: extract linters passthru to separate file
Date: Fri, 24 Oct 2025 22:23:49 +0000
Message-ID: <455383.patch.effe7014bcca@nixpkgs.nixlore.dev>
In-Reply-To: <455383@nixpkgs.nixlore.dev>
References: <455383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455383/commits/effe7014bccaffb2a344048d722264e184675e19
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/python.nix   | 18 ++---------
 .../ni/nixos-rebuild-ng/tests/linters.nix     | 30 +++++++++++++++++++
 2 files changed, 32 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/tests/linters.nix

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/python.nix b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
index 4317f810778f..ae03551174a2 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
@@ -28,7 +28,7 @@
 let
   executable = if withNgSuffix then "nixos-rebuild-ng" else "nixos-rebuild";
 in
-buildPythonApplication rec {
+buildPythonApplication {
   pname = "nixos-rebuild-ng";
   version = lib.trivial.release;
 
@@ -142,21 +142,7 @@ buildPythonApplication rec {
 
         # NOTE: this is a passthru test rather than a build-time test because we
         # want to keep the build closures small
-        linters = runCommand "${pname}-linters" { nativeBuildInputs = [ python-with-pkgs ]; } ''
-          export MYPY_CACHE_DIR="$(mktemp -d)"
-          export RUFF_CACHE_DIR="$(mktemp -d)"
-
-          pushd ${src}
-          echo -e "\x1b[32m## run mypy\x1b[0m"
-          mypy .
-          echo -e "\x1b[32m## run ruff\x1b[0m"
-          ruff check .
-          echo -e "\x1b[32m## run ruff format\x1b[0m"
-          ruff format --check .
-          popd
-
-          touch $out
-        '';
+        linters = pkgs.callPackage ./tests/linters.nix { };
       };
     };
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/tests/linters.nix b/pkgs/by-name/ni/nixos-rebuild-ng/tests/linters.nix
new file mode 100644
index 000000000000..f52e5c321f0b
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/tests/linters.nix
@@ -0,0 +1,30 @@
+{
+  runCommand,
+  python3,
+  nixos-rebuild-ng,
+}:
+
+runCommand "lint-nixos-rebuild-ng"
+  {
+    nativeBuildInputs = [
+      (python3.withPackages (ps: [
+        ps.mypy
+        ps.ruff
+      ]))
+    ];
+  }
+  ''
+    export MYPY_CACHE_DIR="$(mktemp -d)"
+    export RUFF_CACHE_DIR="$(mktemp -d)"
+
+    pushd ${nixos-rebuild-ng.src}
+    echo -e "\x1b[32m## run mypy\x1b[0m"
+    mypy .
+    echo -e "\x1b[32m## run ruff\x1b[0m"
+    ruff check .
+    echo -e "\x1b[32m## run ruff format\x1b[0m"
+    ruff format --check .
+    popd
+
+    touch $out
+  ''
