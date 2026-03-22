From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hegel-ip-client: init at 0.1.4
Date: Sun, 22 Mar 2026 19:51:32 +0000
Message-ID: <502288.patch.7e89adfffa73@nixpkgs.nixlore.dev>
In-Reply-To: <502288@nixpkgs.nixlore.dev>
References: <502288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502288/commits/7e89adfffa73a9ac3c5e22afbbd7d7bddd4a9fef
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hegel-ip-client/default.nix               | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/hegel-ip-client/default.nix

diff --git a/pkgs/development/python-modules/hegel-ip-client/default.nix b/pkgs/development/python-modules/hegel-ip-client/default.nix
new file mode 100644
index 000000000000..32cd8b226527
--- /dev/null
+++ b/pkgs/development/python-modules/hegel-ip-client/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hegel-ip-client";
+  version = "0.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "boazca";
+    repo = "hegel-ip-client";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IKOtZ6mxbFvH1cLT45j/OD3OzAwy6vmtdF584LS5M7A=";
+  };
+
+  build-system = [ setuptools ];
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "hegel_ip_client" ];
+
+  meta = {
+    description = "Python client library for Hegel amplifiers";
+    homepage = "https://github.com/boazca/hegel-ip-client";
+    changelog = "https://github.com/boazca/hegel-ip-client/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 575cdbf09f0e..c5189bc66476 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6958,6 +6958,8 @@ self: super: with self; {
 
   hebg = callPackage ../development/python-modules/hebg { };
 
+  hegel-ip-client = callPackage ../development/python-modules/hegel-ip-client { };
+
   helion = callPackage ../development/python-modules/helion { };
 
   helium = callPackage ../development/python-modules/helium { };
