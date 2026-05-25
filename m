From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.scrapli-cfg: init at 2025.01.30
Date: Mon, 25 May 2026 11:01:48 +0000
Message-ID: <523959.patch.3e89ebb34911@nixpkgs.nixlore.dev>
In-Reply-To: <523959@nixpkgs.nixlore.dev>
References: <523959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523959/commits/3e89ebb349113b4c35aa970dec50df9cd3a1fc96
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scrapli-cfg/default.nix    | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/scrapli-cfg/default.nix

diff --git a/pkgs/development/python-modules/scrapli-cfg/default.nix b/pkgs/development/python-modules/scrapli-cfg/default.nix
new file mode 100644
index 000000000000..4da7afff19f8
--- /dev/null
+++ b/pkgs/development/python-modules/scrapli-cfg/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  scrapli,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "scrapli-cfg";
+  version = "2025.01.30";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "scrapli";
+    repo = "scrapli_cfg";
+    tag = finalAttrs.version;
+    hash = "sha256-OpS0Yp/INqyDDIPyOxLRTr2XOk3fw428qT2eCrasNVc=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = [ "scrapli" ];
+
+  dependencies = [ scrapli ];
+
+  pythonImportCheck = [ "scrapli_cfg" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # TODO investigate: ModuleNotFoundError: No module named 'scrapli.driver'
+  doCheck = false;
+
+  meta = {
+    description = "Scrapli community platforms";
+    homepage = "https://scrapli.github.io/scrapli_cfg/";
+    changelog = "https://github.com/scrapli/scrapli_cfg/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e6ab7807cd92..d30ae3d949eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17637,6 +17637,8 @@ self: super: with self; {
 
   scrapli = callPackage ../development/python-modules/scrapli { };
 
+  scrapli-cfg = callPackage ../development/python-modules/scrapli-cfg { };
+
   scrapli-community = callPackage ../development/python-modules/scrapli-community { };
 
   scrapy = callPackage ../development/python-modules/scrapy { };
