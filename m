From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.python-rako-2025: init at 0.4.4
Date: Sun, 07 Sep 2025 12:39:23 +0000
Message-ID: <440921.patch.12bf6fbb64ab@nixpkgs.nixlore.dev>
In-Reply-To: <440921@nixpkgs.nixlore.dev>
References: <440921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440921/commits/12bf6fbb64ab0ad475698df59cf65cdb815cf8c4
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-rako-2025/default.nix              | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-rako-2025/default.nix

diff --git a/pkgs/development/python-modules/python-rako-2025/default.nix b/pkgs/development/python-modules/python-rako-2025/default.nix
new file mode 100644
index 000000000000..87508e482955
--- /dev/null
+++ b/pkgs/development/python-modules/python-rako-2025/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  aiohttp,
+  asyncio-dgram,
+  xmltodict,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "python-rako-2025";
+  version = "0.4.4";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "simonleigh";
+    repo = "python-rako";
+    rev = "8f85242ca829c158ea5f6496bc457d3c0a4f4b3f";
+    hash = "sha256-MdXNbC0jWXBz8XEQXZ1QMbjSW51wXF40IgMkkAPsj+M=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiohttp
+    asyncio-dgram
+    xmltodict
+  ];
+
+  pythonImportsCheck = [ "python_rako" ];
+
+  meta = with lib; {
+    description = "Asynchronous Python client for Rako Controls Lighting";
+    homepage = "https://github.com/simonleigh/python-rako";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 868696153ff8..7c03688b22cb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14985,6 +14985,8 @@ self: super: with self; {
 
   python-rabbitair = callPackage ../development/python-modules/python-rabbitair { };
 
+  python-rako-2025 = callPackage ../development/python-modules/python-rako-2025 { };
+
   python-rapidjson = callPackage ../development/python-modules/python-rapidjson { };
 
   python-redis-lock = callPackage ../development/python-modules/python-redis-lock { };
