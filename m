From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.zmqtt: init at 0.2.5
Date: Sat, 10 Oct 2026 10:59:02 +0000
Message-ID: <572452.patch.b4ebe8217a62@nixpkgs.nixlore.dev>
In-Reply-To: <572452@nixpkgs.nixlore.dev>
References: <572452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572452/commits/b4ebe8217a62a7f793f46e4b6ef7c573d00ef90a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module for asyncio MQTT 3.1.1 and 5.0

https://github.com/faststream-community/zMQTT
---
 .../python-modules/zmqtt/default.nix          | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/zmqtt/default.nix

diff --git a/pkgs/development/python-modules/zmqtt/default.nix b/pkgs/development/python-modules/zmqtt/default.nix
new file mode 100644
index 000000000000..6dac163d430b
--- /dev/null
+++ b/pkgs/development/python-modules/zmqtt/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  pytest-asyncio,
+  pytest-xdist,
+  pytestCheckHook,
+  typing-extensions,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "zmqtt";
+  version = "0.2.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "faststream-community";
+    repo = "zMQTT";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HMGLhrA6xRJu+OR4K4QJZM1HE4PRr7f3wegxVU5gsXc=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.7,<0.11.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [ typing-extensions ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "zmqtt" ];
+
+  disabledTestMarks = [ "broker" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Module for asyncio MQTT 3.1.1 and 5.0";
+    homepage = "https://github.com/faststream-community/zMQTT";
+    changelog = "https://github.com/faststream-community/zMQTT/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a96a8c7e75c4..d4872ce44c16 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23168,6 +23168,8 @@ self: super: with self; {
 
   zm-py = callPackage ../development/python-modules/zm-py { };
 
+  zmqtt = callPackage ../development/python-modules/zmqtt { };
+
   zodb = callPackage ../development/python-modules/zodb { };
 
   zodbpickle = callPackage ../development/python-modules/zodbpickle { };
