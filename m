From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.sphinxfeed-lsaffre: init at 0.3.6
Date: Tue, 24 Mar 2026 18:19:49 +0000
Message-ID: <503114.patch.7188cd2a6b9b@nixpkgs.nixlore.dev>
In-Reply-To: <503114@nixpkgs.nixlore.dev>
References: <503114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503114/commits/7188cd2a6b9b0b1b9c378ea8efe9f505a83257fe
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a new dependency of khal. The package was almost completely
generated via `nix-init`.
---
 .../sphinxfeed-lsaffre/default.nix            | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinxfeed-lsaffre/default.nix

diff --git a/pkgs/development/python-modules/sphinxfeed-lsaffre/default.nix b/pkgs/development/python-modules/sphinxfeed-lsaffre/default.nix
new file mode 100644
index 000000000000..1bddcab744a7
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxfeed-lsaffre/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  feedgen,
+  python-dateutil,
+  sphinx,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sphinxfeed-lsaffre";
+  version = "0.3.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "lsaffre";
+    repo = "sphinxfeed";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2hS8EzaUlxAqBT0R5NMYAuj3ZMPq+x5nqJnidQOAGfM=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    feedgen
+    python-dateutil
+    sphinx
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  pythonImportsCheck = [
+    "sphinxfeed"
+  ];
+
+  meta = {
+    description = "Automatically generates an RSS feed when a build is run";
+    homepage = "https://github.com/lsaffre/sphinxfeed";
+    changelog = "https://github.com/lsaffre/sphinxfeed/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.antonmosich ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bffdd977ba0f..07742139e40a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18280,6 +18280,8 @@ self: super: with self; {
 
   sphinxext-rediraffe = callPackage ../development/python-modules/sphinxext-rediraffe { };
 
+  sphinxfeed-lsaffre = callPackage ../development/python-modules/sphinxfeed-lsaffre { };
+
   spiderpy = callPackage ../development/python-modules/spiderpy { };
 
   spidev = callPackage ../development/python-modules/spidev { };
