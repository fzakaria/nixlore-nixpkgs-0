From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.redgtech-api: init at 0.1.38
Date: Mon, 23 Mar 2026 17:04:54 +0000
Message-ID: <502722.patch.e4809bd2c267@nixpkgs.nixlore.dev>
In-Reply-To: <502722@nixpkgs.nixlore.dev>
References: <502722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502722/commits/e4809bd2c267622ce4aa920a62033f1bc29fd145
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/redgtech-api/default.nix   | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/redgtech-api/default.nix

diff --git a/pkgs/development/python-modules/redgtech-api/default.nix b/pkgs/development/python-modules/redgtech-api/default.nix
new file mode 100644
index 000000000000..b3226c5fdd91
--- /dev/null
+++ b/pkgs/development/python-modules/redgtech-api/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "redgtech-api";
+  version = "0.1.38";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "redgtech-automacao";
+    repo = "redgtech-python-api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-28hA0ay4oBNiJAsLPuEv7hP/V76Q/+MdwBwvAlNpO1k=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "redgtech_api" ];
+
+  meta = {
+    description = "Python package to interact with the Redgtech API";
+    homepage = "https://github.com/redgtech-automacao/redgtech-python-api";
+    changelog = "https://github.com/redgtech-automacao/redgtech-python-api/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 34deebf50cdc..ae5b8a7efdf6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16590,6 +16590,8 @@ self: super: with self; {
 
   redbaron = callPackage ../development/python-modules/redbaron { };
 
+  redgtech-api = callPackage ../development/python-modules/redgtech-api { };
+
   redis = callPackage ../development/python-modules/redis { };
 
   redis-om = callPackage ../development/python-modules/redis-om { };
