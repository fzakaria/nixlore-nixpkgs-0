From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycurl-requests: init at 0.5.0
Date: Wed, 17 Sep 2025 14:34:48 +0000
Message-ID: <443760.patch.5413138246b0@nixpkgs.nixlore.dev>
In-Reply-To: <443760@nixpkgs.nixlore.dev>
References: <443760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443760/commits/5413138246b07d1a39cb0bdfc1594b98bd376077
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pycurl-requests/default.nix               | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycurl-requests/default.nix

diff --git a/pkgs/development/python-modules/pycurl-requests/default.nix b/pkgs/development/python-modules/pycurl-requests/default.nix
new file mode 100644
index 000000000000..52cad69fec5a
--- /dev/null
+++ b/pkgs/development/python-modules/pycurl-requests/default.nix
@@ -0,0 +1,50 @@
+{
+  buildPythonPackage,
+  chardet,
+  fetchFromGitHub,
+  lib,
+  pycurl,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  version = "0.5.0";
+  pname = "pycurl-requests";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dcoles";
+    repo = "pycurl-requests";
+    tag = "v${version}";
+    hash = "sha256-3EEwwCuJZHf9ePC4sMRHL6tujdGVF6LfHVAIDpLXV7k=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    chardet
+    pycurl
+  ];
+
+  disabledTests = [
+    # tests that require network access
+    "test_connecterror_refused"
+    "test_get_connect_timeout"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pycurl_requests" ];
+
+  meta = {
+    description = "Requests-compatible interface for PycURL";
+    homepage = "https://github.com/dcoles/pycurl-requests";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ polyfloyd ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5e865fd7bf7..00246c5da81d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12795,6 +12795,8 @@ self: super: with self; {
 
   pycurl = callPackage ../development/python-modules/pycurl { };
 
+  pycurl-requests = callPackage ../development/python-modules/pycurl-requests { };
+
   pycxx = callPackage ../development/python-modules/pycxx { };
 
   pycycling = callPackage ../development/python-modules/pycycling { };
