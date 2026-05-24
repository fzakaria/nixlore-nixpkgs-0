From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.scrapli-netconf: init at 2026.01.12
Date: Sun, 24 May 2026 23:18:08 +0000
Message-ID: <523812.patch.e69e3af664ac@nixpkgs.nixlore.dev>
In-Reply-To: <523812@nixpkgs.nixlore.dev>
References: <523812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523812/commits/e69e3af664ac6d79119b5170914ca473e474f61e
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scrapli-netconf/default.nix               | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/scrapli-netconf/default.nix

diff --git a/pkgs/development/python-modules/scrapli-netconf/default.nix b/pkgs/development/python-modules/scrapli-netconf/default.nix
new file mode 100644
index 000000000000..4dca080ee0de
--- /dev/null
+++ b/pkgs/development/python-modules/scrapli-netconf/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  lxml,
+  scrapli,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "scrapli-netconf";
+  version = "2026.01.12";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "scrapli";
+    repo = "scrapli_netconf";
+    tag = finalAttrs.version;
+    hash = "sha256-ob4CBNF5gIJsSdMRosNA7temkPNVQRT7winFq3ghejo";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = [ "scrapli" ];
+
+  dependencies = [
+    scrapli
+    lxml
+  ];
+
+  pythonImportCheck = [ "scrapli_netconf" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # TODO investigate
+  doCheck = false;
+
+  meta = {
+    description = "Fast and flexible Python 3.7+ netconf client specifically for network devices";
+    homepage = "https://scrapli.github.io/scrapli_netconf/";
+    changelog = "https://github.com/scrapli/scrapli_netconf/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3cb912aad358..473f0cf08182 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18689,6 +18689,8 @@ self: super: with self; {
 
   scrapli = callPackage ../development/python-modules/scrapli { };
 
+  scrapli-netconf = callPackage ../development/python-modules/scrapli-netconf { };
+
   scrapy = callPackage ../development/python-modules/scrapy { };
 
   scrapy-deltafetch = callPackage ../development/python-modules/scrapy-deltafetch { };
