From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aionatureremo: init at 0.4.0
Date: Mon, 23 Nov 2026 05:30:26 +0000
Message-ID: <591974.patch.c6cc50963e2e@nixpkgs.nixlore.dev>
In-Reply-To: <591974@nixpkgs.nixlore.dev>
References: <591974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591974/commits/c6cc50963e2ec2ed1272e5e611425f287aeed7bd
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aionatureremo/default.nix  | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/aionatureremo/default.nix

diff --git a/pkgs/development/python-modules/aionatureremo/default.nix b/pkgs/development/python-modules/aionatureremo/default.nix
new file mode 100644
index 000000000000..87c77facc964
--- /dev/null
+++ b/pkgs/development/python-modules/aionatureremo/default.nix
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
+  pname = "aionatureremo";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tnj";
+    repo = "aionatureremo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Z6BfU6f3TD2LY+exUZKYWj/TOcLRKE0wUWXMR/3ddxs=";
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
+  pythonImportsCheck = [ "aionatureremo" ];
+
+  meta = {
+    description = "Asynchronous Python client for the Nature Remo Cloud API";
+    homepage = "https://github.com/tnj/aionatureremo";
+    changelog = "https://github.com/tnj/aionatureremo/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6c7a7b0cc87..a6fc20f98899 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -466,6 +466,8 @@ self: super: with self; {
 
   aionanoleaf2 = callPackage ../development/python-modules/aionanoleaf2 { };
 
+  aionatureremo = callPackage ../development/python-modules/aionatureremo { };
+
   aionotion = callPackage ../development/python-modules/aionotion { };
 
   aiontfy = callPackage ../development/python-modules/aiontfy { };
