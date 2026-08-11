From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiokarakeep: init at 0.3.0
Date: Tue, 11 Aug 2026 04:53:41 +0000
Message-ID: <551350.patch.c668dc7478bd@nixpkgs.nixlore.dev>
In-Reply-To: <551350@nixpkgs.nixlore.dev>
References: <551350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551350/commits/c668dc7478bda5e786672cfb6e393945a509bafd
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiokarakeep/default.nix    | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiokarakeep/default.nix

diff --git a/pkgs/development/python-modules/aiokarakeep/default.nix b/pkgs/development/python-modules/aiokarakeep/default.nix
new file mode 100644
index 000000000000..cfa6d1544925
--- /dev/null
+++ b/pkgs/development/python-modules/aiokarakeep/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiokarakeep";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sli-cka";
+    repo = "aiokarakeep";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FAFJfVnP1SEgt8jCET6oqS6DT/VtdFUTJ8l+HtWq5es=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "aiokarakeep" ];
+
+  meta = {
+    description = "Async Python client for the Karakeep API";
+    homepage = "https://github.com/sli-cka/aiokarakeep";
+    changelog = "https://github.com/sli-cka/aiokarakeep/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e825bfc337a1..383dcc0ddc04 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -396,6 +396,8 @@ self: super: with self; {
 
   aiokafka = callPackage ../development/python-modules/aiokafka { };
 
+  aiokarakeep = callPackage ../development/python-modules/aiokarakeep { };
+
   aiokef = callPackage ../development/python-modules/aiokef { };
 
   aiokem = callPackage ../development/python-modules/aiokem { };
