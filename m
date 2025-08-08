From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.typedmonarchmoney: init at 0.4.4
Date: Fri, 08 Aug 2025 05:47:18 +0000
Message-ID: <431927.patch.087a57b6133c@nixpkgs.nixlore.dev>
In-Reply-To: <431927@nixpkgs.nixlore.dev>
References: <431927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431927/commits/087a57b6133cd3831167eee4ada991db44d1f06e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typedmonarchmoney/default.nix             | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/typedmonarchmoney/default.nix

diff --git a/pkgs/development/python-modules/typedmonarchmoney/default.nix b/pkgs/development/python-modules/typedmonarchmoney/default.nix
new file mode 100644
index 000000000000..ebde8735c40e
--- /dev/null
+++ b/pkgs/development/python-modules/typedmonarchmoney/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  monarchmoney,
+  rich,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "typedmonarchmoney";
+  version = "0.4.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jeeftor";
+    repo = "monarchmoney-typed";
+    tag = "v${version}";
+    hash = "sha256-AM6d7oecKf5aG8zO3I6BGY3/rgtrdzNabCwX8AOlEs4=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    monarchmoney
+    rich
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "typedmonarchmoney" ];
+
+  meta = {
+    description = "Typed wrapper around the Monarch Money API";
+    homepage = "https://github.com/jeeftor/monarchmoney-typed";
+    changelog = "https://github.com/jeeftor/monarchmoney-typed/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c6b93fe6d90..51974b5d460a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18522,6 +18522,8 @@ self: super: with self; {
 
   typed-settings = callPackage ../development/python-modules/typed-settings { };
 
+  typedmonarchmoney = callPackage ../development/python-modules/typedmonarchmoney { };
+
   typedunits = callPackage ../development/python-modules/typedunits { };
 
   typeguard = callPackage ../development/python-modules/typeguard { };
