From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/38] remote-exec: migrate to by-name
Date: Mon, 15 Jun 2026 15:53:06 +0000
Message-ID: <532002.patch.c5ddca4af02a@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/c5ddca4af02a38ffdf556cc814d380a7a6d3685f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a172c8d65b98cc7abdf29c184f958ff8530bf956)
---
 pkgs/by-name/re/remote-exec/package.nix | 68 +++++++++++++++++++++++++
 pkgs/tools/misc/remote-exec/default.nix | 68 -------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 68 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/re/remote-exec/package.nix
 delete mode 100644 pkgs/tools/misc/remote-exec/default.nix

diff --git a/pkgs/by-name/re/remote-exec/package.nix b/pkgs/by-name/re/remote-exec/package.nix
new file mode 100644
index 000000000000..ed738f85dd7b
--- /dev/null
+++ b/pkgs/by-name/re/remote-exec/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  fetchpatch,
+  fetchFromGitHub,
+  rsync,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "remote-exec";
+  version = "1.13.3";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "remote-cli";
+    repo = "remote";
+    tag = "v${version}";
+    hash = "sha256-rsboHJLOHXnpXtsVsvsfKsav8mSbloaq2lzZnU2pw6c=";
+  };
+
+  patches = [
+    # relax install requirements
+    # https://github.com/remote-cli/remote/pull/60.patch
+    (fetchpatch {
+      url = "https://github.com/remote-cli/remote/commit/a2073c30c7f576ad7ceb46e39f996de8d06bf186.patch";
+      hash = "sha256-As0j+yY6LamhOCGFzvjUQoXFv46BN/tRBpvIS7r6DaI=";
+    })
+  ];
+
+  # remove legacy endpoints, we use --multi now
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail '"mremote' '#"mremote'
+  '';
+
+  dependencies = with python3Packages; [
+    click
+    pydantic
+    toml
+    watchdog
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    rsync
+  ];
+
+  checkInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # `watchdog` dependency does not correctly detect fsevents on darwin.
+    # this only affects `remote --stream-changes`
+    "test/test_file_changes.py"
+  ];
+
+  meta = {
+    description = "Work with remote hosts seamlessly via rsync and ssh";
+    homepage = "https://github.com/remote-cli/remote";
+    changelog = "https://github.com/remote-cli/remote/releases/tag/v${version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ pbsds ];
+  };
+}
diff --git a/pkgs/tools/misc/remote-exec/default.nix b/pkgs/tools/misc/remote-exec/default.nix
deleted file mode 100644
index ed738f85dd7b..000000000000
--- a/pkgs/tools/misc/remote-exec/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  python3Packages,
-  fetchpatch,
-  fetchFromGitHub,
-  rsync,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "remote-exec";
-  version = "1.13.3";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "remote-cli";
-    repo = "remote";
-    tag = "v${version}";
-    hash = "sha256-rsboHJLOHXnpXtsVsvsfKsav8mSbloaq2lzZnU2pw6c=";
-  };
-
-  patches = [
-    # relax install requirements
-    # https://github.com/remote-cli/remote/pull/60.patch
-    (fetchpatch {
-      url = "https://github.com/remote-cli/remote/commit/a2073c30c7f576ad7ceb46e39f996de8d06bf186.patch";
-      hash = "sha256-As0j+yY6LamhOCGFzvjUQoXFv46BN/tRBpvIS7r6DaI=";
-    })
-  ];
-
-  # remove legacy endpoints, we use --multi now
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail '"mremote' '#"mremote'
-  '';
-
-  dependencies = with python3Packages; [
-    click
-    pydantic
-    toml
-    watchdog
-  ];
-
-  doCheck = true;
-
-  nativeCheckInputs = [
-    rsync
-  ];
-
-  checkInputs = with python3Packages; [
-    pytestCheckHook
-    pytest-cov-stub
-  ];
-
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
-    # `watchdog` dependency does not correctly detect fsevents on darwin.
-    # this only affects `remote --stream-changes`
-    "test/test_file_changes.py"
-  ];
-
-  meta = {
-    description = "Work with remote hosts seamlessly via rsync and ssh";
-    homepage = "https://github.com/remote-cli/remote";
-    changelog = "https://github.com/remote-cli/remote/releases/tag/v${version}";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ pbsds ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1dcd55b5a76f..658f13778c05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3044,8 +3044,6 @@ with pkgs;
 
   recoll-nox = recoll.override { withGui = false; };
 
-  remote-exec = callPackage ../tools/misc/remote-exec { };
-
   reptor = with python3.pkgs; toPythonApplication reptor;
 
   inherit (callPackage ../development/misc/resholve { })
