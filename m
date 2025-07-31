From: "Siege" <15473103+Siegema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gotrue: init at 2.12.0
Date: Thu, 31 Jul 2025 14:49:07 +0000
Message-ID: <429864.patch.dd705d16acdb@nixpkgs.nixlore.dev>
In-Reply-To: <429864@nixpkgs.nixlore.dev>
References: <429864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429864/commits/dd705d16acdb05fb121aafd734827a185ecdd169
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd97d04c8b35a20f62e67413d27c258a9f1c9421)
---
 .../python-modules/gotrue/default.nix         | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/gotrue/default.nix

diff --git a/pkgs/development/python-modules/gotrue/default.nix b/pkgs/development/python-modules/gotrue/default.nix
new file mode 100644
index 000000000000..8ef7436ecc04
--- /dev/null
+++ b/pkgs/development/python-modules/gotrue/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  httpx,
+  h2,
+  pydantic,
+  pyjwt,
+  pytest-mock,
+}:
+
+buildPythonPackage rec {
+  pname = "gotrue";
+  version = "2.12.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ueoWTuUpZNg2TFUM3hbdDpV2JBpM/+qlLsozn2HR0Us=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    httpx
+    h2
+    pydantic
+    pyjwt
+    pytest-mock
+  ];
+
+  pythonImportsCheck = [ "gotrue" ];
+
+  # test aren't in pypi package
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/supabase/auth-py";
+    license = lib.licenses.mit;
+    description = "Python Client Library for Supabase Auth";
+    maintainers = with lib.maintainers; [ siegema ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa6453bf8a0d..12e8cdab1615 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5931,6 +5931,8 @@ self: super: with self; {
 
   gotify = callPackage ../development/python-modules/gotify { };
 
+  gotrue = callPackage ../development/python-modules/gotrue { };
+
   govee-ble = callPackage ../development/python-modules/govee-ble { };
 
   govee-led-wez = callPackage ../development/python-modules/govee-led-wez { };
