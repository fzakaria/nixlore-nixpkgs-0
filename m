From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python-cas: init at 1.7.2
Date: Sun, 24 May 2026 00:15:24 +0000
Message-ID: <523494.patch.43057f65272f@nixpkgs.nixlore.dev>
In-Reply-To: <523494@nixpkgs.nixlore.dev>
References: <523494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523494/commits/43057f65272f41ec0f96d2241d0093750821b08d
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 .../python-modules/python-cas/default.nix     | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-cas/default.nix

diff --git a/pkgs/development/python-modules/python-cas/default.nix b/pkgs/development/python-modules/python-cas/default.nix
new file mode 100644
index 000000000000..43c3522c61b0
--- /dev/null
+++ b/pkgs/development/python-modules/python-cas/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  lxml,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-cas";
+  version = "1.7.2";
+  pyproject = true;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "python-cas";
+    repo = "python-cas";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1BENcYSVFdZuppbHV3/aRX8wmL1gaguuPngZOSNsoSM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    lxml
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "cas" ];
+
+  meta = {
+    description = "Python CAS (Central Authentication Service) client library";
+    homepage = "https://github.com/python-cas/python-cas";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ccf618720422..c29aa5ca0911 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16896,6 +16896,8 @@ self: super: with self; {
 
   python-can = callPackage ../development/python-modules/python-can { };
 
+  python-cas = callPackage ../development/python-modules/python-cas { };
+
   python-cinderclient = callPackage ../development/python-modules/python-cinderclient { };
 
   python-citybikes = callPackage ../development/python-modules/python-citybikes { };
