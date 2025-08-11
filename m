From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.py-melissa-climate: init at 2.1.2
Date: Mon, 11 Aug 2025 06:39:23 +0000
Message-ID: <432717.patch.77ca22945cd2@nixpkgs.nixlore.dev>
In-Reply-To: <432717@nixpkgs.nixlore.dev>
References: <432717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432717/commits/77ca22945cd29af467679dd95c458a37be7727f5
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../py-melissa-climate/default.nix            | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-melissa-climate/default.nix

diff --git a/pkgs/development/python-modules/py-melissa-climate/default.nix b/pkgs/development/python-modules/py-melissa-climate/default.nix
new file mode 100644
index 000000000000..019b84bbf9fc
--- /dev/null
+++ b/pkgs/development/python-modules/py-melissa-climate/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  requests,
+  requests-futures,
+  pytestCheckHook,
+  mock,
+}:
+
+buildPythonPackage rec {
+  pname = "py-melissa-climate";
+  version = "2.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kennedyshead";
+    repo = "py-melissa-climate";
+    tag = "V${version}";
+    hash = "sha256-Z1A0G3g8dyoG+zUxUTqI/OxczvUVy2kSI04YP0WeXso=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "setup_requires=['setuptools-markdown']," ""
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    requests
+    requests-futures
+  ];
+
+  nativeCheckInputs = [
+    mock
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Disable failing tests due to upstream bugs
+    "test_have_connection"
+    "test_send"
+    "test_send_ok"
+  ];
+
+  pythonImportsCheck = [ "melissa" ];
+
+  meta = {
+    description = "API wrapper for Melissa Climate";
+    homepage = "https://github.com/kennedyshead/py-melissa-climate";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39a62538ad78..8fb45c24ea65 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12260,6 +12260,8 @@ self: super: with self; {
 
   py-madvr2 = callPackage ../development/python-modules/py-madvr2 { };
 
+  py-melissa-climate = callPackage ../development/python-modules/py-melissa-climate { };
+
   py-multiaddr = callPackage ../development/python-modules/py-multiaddr { };
 
   py-multibase = callPackage ../development/python-modules/py-multibase { };
