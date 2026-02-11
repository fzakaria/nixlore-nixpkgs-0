From: "aaronsox" <aaronsox23@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.xai-sdk: init at 1.10.0
Date: Wed, 11 Feb 2026 19:28:45 +0000
Message-ID: <489510.patch.7002289ed4ed@nixpkgs.nixlore.dev>
In-Reply-To: <489510@nixpkgs.nixlore.dev>
References: <489510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489510/commits/7002289ed4ed5d0b8c6df06c22b244c228209189
X-GitHub-Login: aaronsox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xai-sdk/default.nix        | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/xai-sdk/default.nix

diff --git a/pkgs/development/python-modules/xai-sdk/default.nix b/pkgs/development/python-modules/xai-sdk/default.nix
new file mode 100644
index 000000000000..b9b4ca5d91e7
--- /dev/null
+++ b/pkgs/development/python-modules/xai-sdk/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  hatchling,
+  hatch-fancy-pypi-readme,
+  grpcio,
+  protobuf,
+  googleapis-common-protos,
+  pydantic,
+  requests,
+  aiohttp,
+  packaging,
+  opentelemetry-sdk,
+  pytestCheckHook,
+  pytest-asyncio,
+  portpicker,
+}:
+
+buildPythonPackage rec {
+  pname = "xai-sdk";
+  version = "1.10.0";
+  pyproject = true;
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    pname = "xai_sdk";
+    inherit version;
+    hash = "sha256-DdtN7zQpS6EVc7Ok792FEEVr4wSxdd26lqHWh7neow4=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+    hatch-fancy-pypi-readme
+    pytestCheckHook
+  ];
+
+  pythonRelaxDeps = [ "opentelemetry-sdk" ];
+
+  propagatedBuildInputs = [
+    grpcio
+    protobuf
+    googleapis-common-protos
+    pydantic
+    requests
+    aiohttp
+    packaging
+    opentelemetry-sdk
+  ];
+
+  checkInputs = [
+    pytest-asyncio
+    portpicker
+  ];
+
+  pythonImportsCheck = [ "xai_sdk" ];
+
+  meta = with lib; {
+    description = "Official Python SDK for the xAI API (gRPC client)";
+    homepage = "https://github.com/xai-org/xai-sdk-python";
+    changelog = "https://github.com/xai-org/xai-sdk-python/blob/main/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ aaronsox ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2602606f955b..1d1f46ed70d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21764,4 +21764,6 @@ self: super: with self; {
   zxing-cpp = callPackage ../development/python-modules/zxing-cpp { libzxing-cpp = pkgs.zxing-cpp; };
 
   # keep-sorted end
+
+  xai-sdk = callPackage ../development/python-modules/xai-sdk { };
 }
