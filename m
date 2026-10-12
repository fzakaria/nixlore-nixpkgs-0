From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.solaredged: init at 0.5.0
Date: Mon, 12 Oct 2026 02:10:36 +0000
Message-ID: <573048.patch.246cd6dc484b@nixpkgs.nixlore.dev>
In-Reply-To: <573048@nixpkgs.nixlore.dev>
References: <573048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573048/commits/246cd6dc484b84351b275e54e0efd466c9f1d859
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/solaredged/default.nix     | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/solaredged/default.nix

diff --git a/pkgs/development/python-modules/solaredged/default.nix b/pkgs/development/python-modules/solaredged/default.nix
new file mode 100644
index 000000000000..a011be97c1a1
--- /dev/null
+++ b/pkgs/development/python-modules/solaredged/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hypothesis,
+  modbus-connection,
+  poetry-core,
+  pyprojectVersionPatchHook,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  rich,
+  syrupy,
+  textual,
+  textual-plotext,
+  typer,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "solaredged";
+  version = "0.5.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "frenck";
+    repo = "python-solaredged";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5pRVETwRVcNVpBzq28hNrKo6JdaqxZ/kJAztWtXk7vk=";
+  };
+
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    modbus-connection
+  ];
+
+  optional-dependencies = {
+    cli = [
+      rich
+      textual
+      textual-plotext
+      typer
+    ];
+    pymodbus = modbus-connection.optional-dependencies.pymodbus;
+    tmodbus = modbus-connection.optional-dependencies.tmodbus;
+  };
+
+  nativeCheckInputs = [
+    hypothesis
+    pytest-asyncio
+    pytestCheckHook
+    syrupy
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  pythonImportsCheck = [
+    "solaredged"
+  ];
+
+  meta = {
+    description = "Asynchronous Python client for SolarEdge inverters over Modbus";
+    homepage = "https://github.com/frenck/python-solaredged";
+    changelog = "https://github.com/frenck/python-solaredged/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46aabeeefd87..b370abe570b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19474,6 +19474,8 @@ self: super: with self; {
 
   solaredge-web = callPackage ../development/python-modules/solaredge-web { };
 
+  solaredged = callPackage ../development/python-modules/solaredged { };
+
   solarlog-cli = callPackage ../development/python-modules/solarlog-cli { };
 
   solarman-opendata = callPackage ../development/python-modules/solarman-opendata { };
