From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioanylist: init at 1.0.2
Date: Mon, 16 Nov 2026 20:06:46 +0000
Message-ID: <589151.patch.4dd00605efc3@nixpkgs.nixlore.dev>
In-Reply-To: <589151@nixpkgs.nixlore.dev>
References: <589151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589151/commits/4dd00605efc3ba5bf72489dc6b7b4a43a3d308d5
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioanylist/default.nix     | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioanylist/default.nix

diff --git a/pkgs/development/python-modules/aioanylist/default.nix b/pkgs/development/python-modules/aioanylist/default.nix
new file mode 100644
index 000000000000..5e8a46d5c4b0
--- /dev/null
+++ b/pkgs/development/python-modules/aioanylist/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  protobuf,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aioanylist";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "BookCatKid";
+    repo = "aioanylist";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LaDnPsjYbIumGmTBvh4TgwjDa7uA/BflP6bflOoGCg4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    protobuf
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Type checks
+    "mypy"
+  ];
+
+  pythonImportsCheck = [ "aioanylist" ];
+
+  meta = {
+    description = "Async client for AnyList";
+    homepage = "https://github.com/BookCatKid/aioanylist";
+    changelog = "https://github.com/BookCatKid/aioanylist/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e63f1f15e9b0..113444d1a7bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -228,6 +228,8 @@ self: super: with self; {
 
   aioamqp = callPackage ../development/python-modules/aioamqp { };
 
+  aioanylist = callPackage ../development/python-modules/aioanylist { };
+
   aioapcaccess = callPackage ../development/python-modules/aioapcaccess { };
 
   aioapns = callPackage ../development/python-modules/aioapns { };
