From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioharmanluxury: init at 0.2.3
Date: Tue, 11 Aug 2026 04:45:55 +0000
Message-ID: <551347.patch.c7b679c69a7b@nixpkgs.nixlore.dev>
In-Reply-To: <551347@nixpkgs.nixlore.dev>
References: <551347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551347/commits/c7b679c69a7b431d8db9a4ca3a40f4827432e10b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aioharmanluxury/default.nix               | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioharmanluxury/default.nix

diff --git a/pkgs/development/python-modules/aioharmanluxury/default.nix b/pkgs/development/python-modules/aioharmanluxury/default.nix
new file mode 100644
index 000000000000..b1c9a41a0638
--- /dev/null
+++ b/pkgs/development/python-modules/aioharmanluxury/default.nix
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
+  pname = "aioharmanluxury";
+  version = "0.2.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sbesh91";
+    repo = "aioharmanluxury";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cQO4oktFErwYc3sjRuBU+vavaeHjvyCxMZequc2A1jw=";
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
+  pythonImportsCheck = [ "aioharmanluxury" ];
+
+  meta = {
+    description = "Async client for Harman Luxury Audio network streamers";
+    homepage = "https://github.com/sbesh91/aioharmanluxury";
+    changelog = "https://github.com/sbesh91/aioharmanluxury/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e825bfc337a1..c45c887b7d8a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -318,6 +318,8 @@ self: super: with self; {
 
   aiohappyeyeballs = callPackage ../development/python-modules/aiohappyeyeballs { };
 
+  aioharmanluxury = callPackage ../development/python-modules/aioharmanluxury { };
+
   aioharmony = callPackage ../development/python-modules/aioharmony { };
 
   aiohasupervisor = callPackage ../development/python-modules/aiohasupervisor { };
