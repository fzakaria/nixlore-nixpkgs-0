From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mistralai: init at 1.9.11
Date: Fri, 12 Dec 2025 14:50:58 +0000
Message-ID: <470164.patch.8a16e9dffca9@nixpkgs.nixlore.dev>
In-Reply-To: <470164@nixpkgs.nixlore.dev>
References: <470164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470164/commits/8a16e9dffca92fe75d31358fb2a3dcecbeee8e8f
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mistralai/default.nix      | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/mistralai/default.nix

diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
new file mode 100644
index 000000000000..8bac81d2e2b4
--- /dev/null
+++ b/pkgs/development/python-modules/mistralai/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "mistralai";
+  version = "1.9.11";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-PfnkA8MadW7HnnjfJe5zzqPrFfhmk3c+FrFq2vWcm4o=";
+  };
+
+  build-system = [ python3Packages.poetry-core ];
+
+  dependencies = with python3Packages; [
+    eval-type-backport
+    httpx
+    invoke
+    pydantic
+    python-dateutil
+    pyyaml
+    typing-inspection
+  ];
+
+  optional-dependencies = with python3Packages; {
+    agents = [
+      authlib
+      griffe
+      mcp
+    ];
+    gcp = [
+      google-auth
+      requests
+    ];
+  };
+
+  pythonImportsCheck = [ "mistralai" ];
+
+  meta = {
+    description = "Python Client SDK for the Mistral AI API";
+    homepage = "https://pypi.org/project/mistralai/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mana-byte ];
+  };
+}
