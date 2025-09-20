From: "Peter Lehmann" <xgwq@xnee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.munge: init at 1.4.0
Date: Sat, 20 Sep 2025 14:44:21 +0000
Message-ID: <444659.patch.37b747d4d69e@nixpkgs.nixlore.dev>
In-Reply-To: <444659@nixpkgs.nixlore.dev>
References: <444659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444659/commits/37b747d4d69e3b33bfc6479bf4342fa8e23f1158
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/munge/default.nix          | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/munge/default.nix

diff --git a/pkgs/development/python-modules/munge/default.nix b/pkgs/development/python-modules/munge/default.nix
new file mode 100644
index 000000000000..05320e2f4526
--- /dev/null
+++ b/pkgs/development/python-modules/munge/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  python,
+  fetchPypi,
+}:
+
+python.pkgs.buildPythonPackage rec {
+  pname = "munge";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-L4wVbmJPzJk/zhv+5blznxG1Bcf1gVYr1rtGYVwfNWo=";
+  };
+
+  build-system = [
+    python.pkgs.hatchling
+  ];
+
+  dependencies = with python.pkgs; [
+    charset-normalizer
+    click
+    pyyaml
+    requests
+    toml
+    tomlkit
+    urllib3
+  ];
+
+  optional-dependencies = with python.pkgs; {
+    toml = [
+      toml
+    ];
+    tomlkit = [
+      tomlkit
+    ];
+    yaml = [
+      pyyaml
+    ];
+  };
+
+  pythonImportsCheck = [
+    "munge"
+  ];
+
+  meta = {
+    description = "Data manipulation library and client";
+    homepage = "https://pypi.org/project/munge/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ xgwq ];
+    mainProgram = "munge";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5e865fd7bf7..be96b0c51686 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9809,6 +9809,8 @@ self: super: with self; {
 
   mung = callPackage ../development/python-modules/mung { };
 
+  munge = callPackage ../development/python-modules/munge { };
+
   munkres = callPackage ../development/python-modules/munkres { };
 
   murmurhash = callPackage ../development/python-modules/murmurhash { };
