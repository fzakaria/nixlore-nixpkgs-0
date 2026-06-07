From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cielo-connect-api: init at 1.0.6
Date: Sun, 07 Jun 2026 03:15:47 +0000
Message-ID: <529009.patch.21f2c8b2c7a9@nixpkgs.nixlore.dev>
In-Reply-To: <529009@nixpkgs.nixlore.dev>
References: <529009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529009/commits/21f2c8b2c7a9c6f3b874a88147549123c56c9477
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cielo-connect-api/default.nix             | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/cielo-connect-api/default.nix

diff --git a/pkgs/development/python-modules/cielo-connect-api/default.nix b/pkgs/development/python-modules/cielo-connect-api/default.nix
new file mode 100644
index 000000000000..a52e67aa1605
--- /dev/null
+++ b/pkgs/development/python-modules/cielo-connect-api/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cielo-connect-api";
+  version = "1.0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cielo-connect";
+    repo = "cielo-connect-api";
+    tag = finalAttrs.version;
+    hash = "sha256-rFI3oNv8TYLwSu5Mofg2SjNcfq0WoVoN0KReigLj5ZU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  pythonImportsCheck = [ "cieloconnectapi" ];
+
+  meta = {
+    description = "Async Python API client for Cielo Home devices";
+    homepage = "https://github.com/cielo-connect/cielo-connect-api";
+    changelog = "https://github.com/cielo-connect/cielo-connect-api/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ba293e3e670f..a329303b0b62 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2757,6 +2757,8 @@ self: super: with self; {
 
   ci-py = callPackage ../development/python-modules/ci-py { };
 
+  cielo-connect-api = callPackage ../development/python-modules/cielo-connect-api { };
+
   cinemagoer = callPackage ../development/python-modules/cinemagoer { };
 
   circuit-webhook = callPackage ../development/python-modules/circuit-webhook { };
