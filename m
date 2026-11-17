From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyhaseiq: init at 0.2.1
Date: Tue, 17 Nov 2026 17:02:44 +0000
Message-ID: <589583.patch.30fd4f3ec15a@nixpkgs.nixlore.dev>
In-Reply-To: <589583@nixpkgs.nixlore.dev>
References: <589583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589583/commits/30fd4f3ec15a640c559b340b71f122f170b3cfa4
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyhaseiq/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyhaseiq/default.nix

diff --git a/pkgs/development/python-modules/pyhaseiq/default.nix b/pkgs/development/python-modules/pyhaseiq/default.nix
new file mode 100644
index 000000000000..ac1fd7c33046
--- /dev/null
+++ b/pkgs/development/python-modules/pyhaseiq/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  websockets,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyhaseiq";
+  version = "0.2.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.13";
+
+  src = fetchFromGitHub {
+    owner = "bbayszczak";
+    repo = "pyhaseiq";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cuG4gzDQAT+yAF7EwWdBG2hD6Q1X/LMGhEBSSlba6os=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ websockets ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pyhaseiq" ];
+
+  meta = {
+    description = "Read-only library for Hase iQ wood stoves over their local WebSocket";
+    homepage = "https://github.com/bbayszczak/pyhaseiq";
+    changelog = "https://github.com/bbayszczak/pyhaseiq/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2d398202ea5..2911f07c24e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15404,6 +15404,8 @@ self: super: with self; {
 
   pyhanko-certvalidator = callPackage ../development/python-modules/pyhanko-certvalidator { };
 
+  pyhaseiq = callPackage ../development/python-modules/pyhaseiq { };
+
   pyhaversion = callPackage ../development/python-modules/pyhaversion { };
 
   pyhcl = callPackage ../development/python-modules/pyhcl { };
