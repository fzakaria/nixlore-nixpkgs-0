From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.aiscot: init at 7.1.3
Date: Thu, 28 May 2026 20:42:52 +0000
Message-ID: <525346.patch.ee67f96dfb14@nixpkgs.nixlore.dev>
In-Reply-To: <525346@nixpkgs.nixlore.dev>
References: <525346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525346/commits/ee67f96dfb14b4132b8f3e6a639014435389cc52
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiscot/default.nix         | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiscot/default.nix

diff --git a/pkgs/development/python-modules/aiscot/default.nix b/pkgs/development/python-modules/aiscot/default.nix
new file mode 100644
index 000000000000..a3f5c4a03bf1
--- /dev/null
+++ b/pkgs/development/python-modules/aiscot/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  pytak,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiscot";
+  version = "7.1.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "snstac";
+    repo = "aiscot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BZwDKVyF0AJVCq3YrMiX0PQjfpGMTBpTsQzqXGDBo8M=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pytak ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "aiscot" ];
+
+  meta = {
+    description = "Display Ships in TAK - AIS to TAK Gateway";
+    homepage = "https://github.com/snstac/aiscot";
+    changelog = "https://github.com/snstac/aiscot/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4c35f3714d5..b46a5cb1ae87 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -640,6 +640,8 @@ self: super: with self; {
 
   airtouch5py = callPackage ../development/python-modules/airtouch5py { };
 
+  aiscot = callPackage ../development/python-modules/aiscot { };
+
   aistore = callPackage ../development/python-modules/aistore { };
 
   aistudio-sdk = callPackage ../development/python-modules/aistudio-sdk { };
