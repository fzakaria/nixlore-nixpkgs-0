From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pychromedevtools: init at 1.0.4
Date: Sat, 01 Aug 2026 15:49:01 +0000
Message-ID: <548116.patch.a34f32457019@nixpkgs.nixlore.dev>
In-Reply-To: <548116@nixpkgs.nixlore.dev>
References: <548116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548116/commits/a34f32457019b2275f629e733e214854fc85dc0a
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT
---
 .../pychromedevtools/default.nix              | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pychromedevtools/default.nix

diff --git a/pkgs/development/python-modules/pychromedevtools/default.nix b/pkgs/development/python-modules/pychromedevtools/default.nix
new file mode 100644
index 000000000000..3380407225bb
--- /dev/null
+++ b/pkgs/development/python-modules/pychromedevtools/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  websocket-client,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pychromedevtools";
+  version = "1.0.4";
+  __structuredAttrs = true;
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "marty90";
+    repo = "PyChromeDevTools";
+    tag = finalAttrs.version;
+    hash = "sha256-oFv8kfIYP0iJlPyA3EulwB4z7z1kZ/1gOBEKsV+SUHY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    requests
+    websocket-client
+  ];
+
+  pythonImportsCheck = [
+    "PyChromeDevTools"
+  ];
+
+  meta = {
+    description = "Python module that allows one to interact with Google Chrome using Chrome DevTools Protocol";
+    homepage = "https://github.com/marty90/PyChromeDevTools";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      haansn08
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 856df6ce5b36..0077466722c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14231,6 +14231,8 @@ self: super: with self; {
 
   pychromecast = callPackage ../development/python-modules/pychromecast { };
 
+  pychromedevtools = callPackage ../development/python-modules/pychromedevtools { };
+
   pycifrw = callPackage ../development/python-modules/pycifrw { };
 
   pycketcasts = callPackage ../development/python-modules/pycketcasts { };
