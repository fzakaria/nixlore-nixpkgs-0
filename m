From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.http-tools: init at 6.0.1
Date: Fri, 22 Aug 2025 17:25:14 +0000
Message-ID: <435936.patch.d9027851b4a9@nixpkgs.nixlore.dev>
In-Reply-To: <435936@nixpkgs.nixlore.dev>
References: <435936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936/commits/d9027851b4a98c115ccd0460fb3b69aa2fe25413
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/http-tools/default.nix     | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/http-tools/default.nix

diff --git a/pkgs/development/python-modules/http-tools/default.nix b/pkgs/development/python-modules/http-tools/default.nix
new file mode 100644
index 000000000000..a4dbdc91e5a7
--- /dev/null
+++ b/pkgs/development/python-modules/http-tools/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  mitmproxy,
+  markupsafe,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "http-tools";
+  version = "6.0.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "MobSF";
+    repo = "httptools";
+    tag = finalAttrs.version;
+    hash = "sha256-ZQLrWAAImVt8AzCPXbza+Ee68P8xwGU+kPVkPStMxSI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    mitmproxy
+    markupsafe
+  ];
+
+  pythonRelaxDeps = [
+    "mitmproxy"
+  ];
+
+  pythonImportsCheck = [ "http_tools" ];
+
+  meta = {
+    description = "httptools helps you to capture, repeat and live intercept HTTP requests with scripting capabilities";
+    homepage = "https://github.com/MobSF/httptools";
+    changelog = "https://github.com/MobSF/httptools/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 483b8fd067e3..4ac5aae77c8a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7801,6 +7801,8 @@ self: super: with self; {
 
   http-snapshot = callPackage ../development/python-modules/http-snapshot { };
 
+  http-tools = callPackage ../development/python-modules/http-tools { };
+
   httpagentparser = callPackage ../development/python-modules/httpagentparser { };
 
   httpauth = callPackage ../development/python-modules/httpauth { };
