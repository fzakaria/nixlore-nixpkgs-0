From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bacpypes3: init at 0.0.108
Date: Mon, 26 Oct 2026 20:20:49 +0000
Message-ID: <579379.patch.a66eb538942a@nixpkgs.nixlore.dev>
In-Reply-To: <579379@nixpkgs.nixlore.dev>
References: <579379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579379/commits/a66eb538942a71fc8f9f2fd96293b20da260472f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BACnet communications library

https://github.com/JoelBender/bacpypes3
---
 .../python-modules/bacpypes3/default.nix      | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/bacpypes3/default.nix

diff --git a/pkgs/development/python-modules/bacpypes3/default.nix b/pkgs/development/python-modules/bacpypes3/default.nix
new file mode 100644
index 000000000000..ae5f9cf4fdab
--- /dev/null
+++ b/pkgs/development/python-modules/bacpypes3/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  ifaddr,
+  mcp,
+  nix-update-script,
+  pydantic,
+  pyprojectVersionPatchHook,
+  pytest-asyncio,
+  pytestCheckHook,
+  python-libpcap,
+  pyyaml,
+  rdflib,
+  websockets,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bacpypes3";
+  version = "0.0.108";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "JoelBender";
+    repo = "bacpypes3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tl4lbIW2ADYtDcYLOocy0nmW5t04JKAfmbHyESPZiW0=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  optional-dependencies = {
+    ifaddr = [ ifaddr ];
+    mcp = [
+      mcp
+      pydantic
+    ];
+    pylibpcap = [ python-libpcap ];
+    rdflib = [ rdflib ];
+    websockets = [ websockets ];
+    yaml = [ pyyaml ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
+  pythonImportsCheck = [ "bacpypes3" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "BACnet communications library";
+    homepage = "https://github.com/JoelBender/bacpypes3";
+    changelog = "https://github.com/JoelBender/bacpypes3/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02626b8aac5d..07ecade9a4e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2193,6 +2193,8 @@ self: super: with self; {
 
   bacpypes = callPackage ../development/python-modules/bacpypes { };
 
+  bacpypes3 = callPackage ../development/python-modules/bacpypes3 { };
+
   badauth = callPackage ../development/python-modules/badauth { };
 
   badges = callPackage ../development/python-modules/badges { };
