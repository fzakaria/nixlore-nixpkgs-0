From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.scrapli: init at 2.0.0-rc.7
Date: Mon, 25 May 2026 11:01:46 +0000
Message-ID: <523959.patch.3bcb2a046bc6@nixpkgs.nixlore.dev>
In-Reply-To: <523959@nixpkgs.nixlore.dev>
References: <523959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523959/commits/3bcb2a046bc67a2e2a1f418bf39c204c60c8677d
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scrapli/default.nix        | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/scrapli/default.nix

diff --git a/pkgs/development/python-modules/scrapli/default.nix b/pkgs/development/python-modules/scrapli/default.nix
new file mode 100644
index 000000000000..b8ead51359c3
--- /dev/null
+++ b/pkgs/development/python-modules/scrapli/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  ziglang,
+  pytest-asyncio,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "scrapli";
+  version = "2.0.0-rc.7";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "carlmontanari";
+    repo = "scrapli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Yq06QxeFxr1A2cqetmIw/MRVvcwM6h7BBKr4ehzVk9o=";
+  };
+
+  preBuild = ''
+    substituteInPlace setup.py --replace-fail '"bdist_wheel": LibscrapliBdist,' ""
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ ziglang ];
+
+  pythonImportCheck = "scrapli";
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  # TODO investigate
+  doCheck = false;
+
+  meta = {
+    description = "Fast, flexible, sync/async, Python 3.10+ screen scraping client specifically for network devices";
+    homepage = "https://github.com/carlmontanari/scrapli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d3ad2ab06af..94ed6ba9e250 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17635,6 +17635,8 @@ self: super: with self; {
 
   scrap-engine = callPackage ../development/python-modules/scrap-engine { };
 
+  scrapli = callPackage ../development/python-modules/scrapli { };
+
   scrapy = callPackage ../development/python-modules/scrapy { };
 
   scrapy-deltafetch = callPackage ../development/python-modules/scrapy-deltafetch { };
