From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.concord232: init at 0.15
Date: Mon, 18 Aug 2025 03:02:58 +0000
Message-ID: <434626.patch.d32278bffa25@nixpkgs.nixlore.dev>
In-Reply-To: <434626@nixpkgs.nixlore.dev>
References: <434626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434626/commits/d32278bffa25fe906680fd026bd79da943039e7d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/concord232/default.nix     | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/concord232/default.nix

diff --git a/pkgs/development/python-modules/concord232/default.nix b/pkgs/development/python-modules/concord232/default.nix
new file mode 100644
index 000000000000..33265242b0e7
--- /dev/null
+++ b/pkgs/development/python-modules/concord232/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  stevedore,
+  prettytable,
+  pyserial,
+  flask,
+}:
+
+buildPythonPackage rec {
+  pname = "concord232";
+  version = "0.15";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "JasonCarter80";
+    repo = "concord232";
+    tag = "v${version}";
+    hash = "sha256-qMHFOKuNuk4Z/FDNRqh1nsnA5vCW+9YXGK6d7Td5O5s=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    stevedore
+    prettytable
+    pyserial
+    flask
+  ];
+
+  # Package has no tests
+  doCheck = false;
+
+  meta = {
+    description = "GE Concord 4 RS232 Serial Interface Library and Server";
+    homepage = "https://github.com/JasonCarter80/concord232";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 897ed22dd676..120a967dd508 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2867,6 +2867,8 @@ self: super: with self; {
 
   compressed-tensors = callPackage ../development/python-modules/compressed-tensors { };
 
+  concord232 = callPackage ../development/python-modules/concord232 { };
+
   concurrent-log-handler = callPackage ../development/python-modules/concurrent-log-handler { };
 
   conda = callPackage ../development/python-modules/conda { };
