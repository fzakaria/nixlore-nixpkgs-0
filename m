From: "Fireye" <codekai16@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313.pkgs.signalbot: init at 0.19.1
Date: Thu, 18 Sep 2025 19:48:26 +0000
Message-ID: <444104.patch.d845aacef9ba@nixpkgs.nixlore.dev>
In-Reply-To: <444104@nixpkgs.nixlore.dev>
References: <444104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444104/commits/d845aacef9bae4ba0a635d989f4570127baa4085
X-GitHub-Login: Fireye04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/signalbot/default.nix      | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/signalbot/default.nix

diff --git a/pkgs/development/python-modules/signalbot/default.nix b/pkgs/development/python-modules/signalbot/default.nix
new file mode 100644
index 000000000000..509a41865cdc
--- /dev/null
+++ b/pkgs/development/python-modules/signalbot/default.nix
@@ -0,0 +1,44 @@
+# Code structure based off the python btrfs nixpkgs module
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  apscheduler,
+  aiohttp,
+  phonenumbers,
+  websockets,
+  pydantic,
+  packaging,
+}:
+buildPythonPackage rec {
+  pname = "signalbot";
+  version = "0.19.1";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-qT6IkeIB4jxZEtUExYzVwdfEirnGZj61J/d1e+x1Jxw=";
+  };
+
+  dependencies = [
+    poetry-core
+    apscheduler
+    aiohttp
+    phonenumbers
+    pydantic
+    websockets
+    packaging
+  ];
+
+  pythonImportsCheck = [ "signalbot" ];
+
+  meta = with lib; {
+    description = "Python package to build your own Signal bots";
+    homepage = "https://github.com/filipre/signalbot";
+    license = lib.licenses.mit;
+    maintainers = with maintainers; [
+      Fireye04
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5e244bd7b437..a9222da5ecdd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16707,6 +16707,8 @@ self: super: with self; {
 
   sievelib = callPackage ../development/python-modules/sievelib { };
 
+  signalbot = callPackage ../development/python-modules/signalbot { };
+
   signalslot = callPackage ../development/python-modules/signalslot { };
 
   signedjson = callPackage ../development/python-modules/signedjson { };
