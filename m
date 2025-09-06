From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.async-property: init at 0.2.2
Date: Sat, 06 Sep 2025 13:05:00 +0000
Message-ID: <440662.patch.4b73768dc484@nixpkgs.nixlore.dev>
In-Reply-To: <440662@nixpkgs.nixlore.dev>
References: <440662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440662/commits/4b73768dc4846bb2159ff60be35eca4e5771b8c9
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/async-property/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/async-property/default.nix

diff --git a/pkgs/development/python-modules/async-property/default.nix b/pkgs/development/python-modules/async-property/default.nix
new file mode 100644
index 000000000000..19144b68e993
--- /dev/null
+++ b/pkgs/development/python-modules/async-property/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "async-property";
+  version = "0.2.2";
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  src = fetchFromGitHub {
+    owner = "ryananguiano";
+    repo = "async_property";
+    rev = "v${version}";
+    sha256 = "sha256-Bn8PDAGNLeL3/g6mB9lGQm1jblHIOJl2w248McJ3oaE=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "pytest-runner" ""
+  '';
+
+  nativeCheckInputs = [
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [ "async_property" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/ryananguiano/async_property";
+    description = "Python decorator for async properties";
+    license = licenses.mit;
+    maintainers = with maintainers; [ graham33 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 868696153ff8..51f92164079b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1033,6 +1033,8 @@ self: super: with self; {
 
   async-modbus = callPackage ../development/python-modules/async-modbus { };
 
+  async-property = callPackage ../development/python-modules/async-property { };
+
   async-stagger = callPackage ../development/python-modules/async-stagger { };
 
   async-timeout = callPackage ../development/python-modules/async-timeout { };
