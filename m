From: "znaniye" <zn4niye@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.aiocmd: init at 0.1.5
Date: Sat, 26 Jul 2025 19:55:20 +0000
Message-ID: <428681.patch.fbae6414248d@nixpkgs.nixlore.dev>
In-Reply-To: <428681@nixpkgs.nixlore.dev>
References: <428681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428681/commits/fbae6414248df96d1d0ef2fc38cd272373748bd6
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiocmd/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiocmd/default.nix

diff --git a/pkgs/development/python-modules/aiocmd/default.nix b/pkgs/development/python-modules/aiocmd/default.nix
new file mode 100644
index 000000000000..a35a63f5f002
--- /dev/null
+++ b/pkgs/development/python-modules/aiocmd/default.nix
@@ -0,0 +1,35 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  prompt-toolkit,
+  setuptools,
+}:
+buildPythonPackage rec {
+  name = "aiocmd";
+  version = "0.1.5";
+  src = fetchFromGitHub {
+    owner = "KimiNewt";
+    repo = "aiocmd";
+    tag = "v${version}";
+    hash = "sha256-C8dpeMTaoOMgfNP19JUYKUf+Vyw36Ry6dHkhaSm/QNk=";
+  };
+
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  dependencies = [ prompt-toolkit ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "aiocmd" ];
+
+  meta = {
+    description = "Asyncio-based automatic CLI creation tool using prompt-toolkit";
+    homepage = "https://github.com/KimiNewt/aiocmd";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.znaniye ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2d3c984bebaf..41df3bbd0753 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -226,6 +226,8 @@ self: super: with self; {
 
   aiocache = callPackage ../development/python-modules/aiocache { };
 
+  aiocmd = callPackage ../development/python-modules/aiocmd { };
+
   aiocoap = callPackage ../development/python-modules/aiocoap { };
 
   aiocomelit = callPackage ../development/python-modules/aiocomelit { };
