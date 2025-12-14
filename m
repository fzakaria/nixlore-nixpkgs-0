From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python313Packages.alibabacloud-credentials: init at 1.0.4
Date: Sun, 14 Dec 2025 13:54:36 +0000
Message-ID: <470741.patch.902d8b0dc181@nixpkgs.nixlore.dev>
In-Reply-To: <470741@nixpkgs.nixlore.dev>
References: <470741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470741/commits/902d8b0dc181ce524f51a99230e71bc72ff0ea55
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliyun Credentials Library for Python

https://pypi.org/project/alibabacloud-credentials/
---
 .../alibabacloud-credentials/default.nix      | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-credentials/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-credentials/default.nix b/pkgs/development/python-modules/alibabacloud-credentials/default.nix
new file mode 100644
index 000000000000..c4ae9ef1490f
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-credentials/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  aiofiles,
+  alibabacloud-credentials-api,
+  alibabacloud-tea,
+  apscheduler,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "alibabacloud-credentials";
+  version = "1.0.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_credentials";
+    inherit version;
+    hash = "sha256-K3GrMHRSZ6vVJNZPvgY/fgJknaKrbarx7sBXM7f5yPE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiofiles
+    alibabacloud-credentials-api
+    alibabacloud-tea
+    apscheduler
+  ];
+
+  pythonImportsCheck = [ "alibabacloud_credentials" ];
+
+  # Module has only tests in the untagged upstream repo
+  doCheck = false;
+
+  meta = {
+    description = "Aliyun Credentials Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-credentials/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
