From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-clementine-remote: init at 1.0.3
Date: Sat, 23 Aug 2025 17:32:38 +0000
Message-ID: <436247.patch.e7c7aae4c2e1@nixpkgs.nixlore.dev>
In-Reply-To: <436247@nixpkgs.nixlore.dev>
References: <436247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436247/commits/e7c7aae4c2e100a76988e1e173bd7b966941b08e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-clementine-remote/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-clementine-remote/default.nix

diff --git a/pkgs/development/python-modules/python-clementine-remote/default.nix b/pkgs/development/python-modules/python-clementine-remote/default.nix
new file mode 100644
index 000000000000..00abc62b2075
--- /dev/null
+++ b/pkgs/development/python-modules/python-clementine-remote/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  protobuf,
+}:
+
+buildPythonPackage rec {
+  pname = "python-clementine-remote";
+  version = "1.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jjmontesl";
+    repo = "python-clementine-remote";
+    tag = version;
+    hash = "sha256-tPaxRBvt+tW4yV5Ap3YxMQxK3o7BJF3nP/wzBJeDgic=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ protobuf ];
+
+  # Project has no tests
+  doCheck = false;
+
+  env = {
+    # https://github.com/jjmontesl/python-clementine-remote/pull/7
+    PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
+  };
+
+  pythonImportsCheck = [ "clementineremote" ];
+
+  meta = {
+    description = "Python library and CLI for the Clementine Music Player remote protocol";
+    homepage = "https://github.com/jjmontesl/python-clementine-remote";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ab625e0ebb8..ab2c825e6686 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14575,6 +14575,8 @@ self: super: with self; {
 
   python-cinderclient = callPackage ../development/python-modules/python-cinderclient { };
 
+  python-clementine-remote = callPackage ../development/python-modules/python-clementine-remote { };
+
   python-codon-tables = callPackage ../development/python-modules/python-codon-tables { };
 
   python-coinmarketcap = callPackage ../development/python-modules/python-coinmarketcap { };
