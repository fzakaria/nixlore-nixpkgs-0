From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/43] remote-exec: migrate to by-name
Date: Mon, 11 May 2026 22:15:45 +0000
Message-ID: <519173.patch.8567f86ba202@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/8567f86ba2029e38bfa1c50cadfd5a2690cd181a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remote-exec/package.nix | 68 +++++++++++++++++++++++
 pkgs/tools/misc/remote-exec/default.nix | 74 -------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 68 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/re/remote-exec/package.nix
 delete mode 100644 pkgs/tools/misc/remote-exec/default.nix

diff --git a/pkgs/by-name/re/remote-exec/package.nix b/pkgs/by-name/re/remote-exec/package.nix
new file mode 100644
index 000000000000..e19193016e86
--- /dev/null
+++ b/pkgs/by-name/re/remote-exec/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  fetchFromGitHub,
+  python3Packages,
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
+  dependencies = [
+    python3Packages.click
+    python3Packages.pydantic
+    python3Packages.toml
+    python3Packages.watchdog
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    rsync
+  ];
+
+  checkInputs = [
+    python3Packages.pytestCheckHook
+    python3Packages.pytest-cov-stub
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
index fb4c4e1e3355..000000000000
--- a/pkgs/tools/misc/remote-exec/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchpatch,
-  fetchFromGitHub,
-  buildPythonApplication,
-  click,
-  pydantic,
-  toml,
-  watchdog,
-  pytestCheckHook,
-  pytest-cov-stub,
-  rsync,
-}:
-
-buildPythonApplication rec {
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
-  dependencies = [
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
-  checkInputs = [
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
index f0038f621af2..f9c504eae7d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3164,8 +3164,6 @@ with pkgs;
 
   recoll-nox = recoll.override { withGui = false; };
 
-  remote-exec = python3Packages.callPackage ../tools/misc/remote-exec { };
-
   reptor = with python3.pkgs; toPythonApplication reptor;
 
   rescuetime = libsForQt5.callPackage ../applications/misc/rescuetime { };
