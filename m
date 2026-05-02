From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3Packages.ts1-signatures: rename to th1
Date: Sat, 02 May 2026 12:15:24 +0000
Message-ID: <515858.patch.174fbb6eb207@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/174fbb6eb207d58baa469905e551f13600e1f2bb
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Match the project name from pyproject.toml, which pythonRuntimeDepsCheck requires.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 nixos/tests/curl-impersonate.nix              |  2 +-
 .../python-modules/th1/default.nix            | 41 +++++++++++++++++++
 .../python-modules/ts1-signatures/default.nix | 41 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 45 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/development/python-modules/th1/default.nix
 delete mode 100644 pkgs/development/python-modules/ts1-signatures/default.nix

diff --git a/nixos/tests/curl-impersonate.nix b/nixos/tests/curl-impersonate.nix
index d18fa665acee..04157ad29afe 100644
--- a/nixos/tests/curl-impersonate.nix
+++ b/nixos/tests/curl-impersonate.nix
@@ -122,7 +122,7 @@ let
           pyyaml
           pytest-asyncio
           dpkt
-          ts1-signatures
+          th1
         ]
       }"
 
diff --git a/pkgs/development/python-modules/th1/default.nix b/pkgs/development/python-modules/th1/default.nix
new file mode 100644
index 000000000000..677cef8a8bca
--- /dev/null
+++ b/pkgs/development/python-modules/th1/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  dpkt,
+  pyyaml,
+  pytestCheckHook,
+}:
+buildPythonPackage {
+  pname = "th1";
+  version = "0-unstable-2024-08-10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "yifeikong";
+    repo = "th1";
+    rev = "efa682bd37c668ae00d2225deb753e01f6cd1406";
+    hash = "sha256-fz5EFPO5UPPbFnqe4wE1y2lIROPByse9awyBa49o8ZE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    dpkt
+    pyyaml
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    "test_nghttpd_log_parsing" # Attempts to load things from logs/ which it cannot find for some reason.
+  ];
+
+  meta = {
+    description = "TLS and HTTP signature and fingerprint library";
+    homepage = "https://github.com/yifeikong/th1";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/ts1-signatures/default.nix b/pkgs/development/python-modules/ts1-signatures/default.nix
deleted file mode 100644
index fca8f786323b..000000000000
--- a/pkgs/development/python-modules/ts1-signatures/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  dpkt,
-  pyyaml,
-  pytestCheckHook,
-}:
-buildPythonPackage {
-  pname = "ts1-signatures";
-  version = "0-unstable-2024-08-10";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "yifeikong";
-    repo = "th1";
-    rev = "efa682bd37c668ae00d2225deb753e01f6cd1406";
-    hash = "sha256-fz5EFPO5UPPbFnqe4wE1y2lIROPByse9awyBa49o8ZE=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    dpkt
-    pyyaml
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTests = [
-    "test_nghttpd_log_parsing" # Attempts to load things from logs/ which it cannot find for some reason.
-  ];
-
-  meta = {
-    description = "TLS and HTTP signature and fingerprint library";
-    homepage = "https://github.com/yifeikong/th1";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 66acc4e78ea8..c998e887aa58 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -812,6 +812,7 @@ mapAliases {
   treeo = throw "treeo has been removed because it has been marked as broken since 2023."; # Added 2025-10-11
   treex = throw "treex has been removed because it has transitively been marked as broken since 2023."; # Added 2025-10-11
   trezor_agent = throw "'trezor_agent' has been renamed to/replaced by 'trezor-agent'"; # Converted to throw 2025-10-29
+  ts1-signatures = warnAlias "'ts1-signatures' has been renamed to 'th1'" th1; # Added 2026-11-07
   tvdb_api = throw "'tvdb_api' has been renamed to/replaced by 'tvdb-api'"; # Converted to throw 2025-10-29
   tweedledum = throw "'tweedledum' has been removed due to lack of upstream maintenance."; # Added 2025-11-22
   twitter = throw "'twitter' has been removed because it was archived upstream"; # Added 2026-09-06
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebb6b0ca8d29..7c3880bb7302 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20888,6 +20888,8 @@ self: super: with self; {
 
   tftpy = callPackage ../development/python-modules/tftpy { };
 
+  th1 = callPackage ../development/python-modules/th1 { };
+
   theben-conexa-smgw = callPackage ../development/python-modules/theben-conexa-smgw { };
 
   thefuzz = callPackage ../development/python-modules/thefuzz { };
@@ -21456,8 +21458,6 @@ self: super: with self; {
 
   trytond = callPackage ../development/python-modules/trytond { };
 
-  ts1-signatures = callPackage ../development/python-modules/ts1-signatures { };
-
   tsfresh = callPackage ../development/python-modules/tsfresh { };
 
   tsid = callPackage ../development/python-modules/tsid { inherit (pkgs) tsid; };
