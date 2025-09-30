From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.momongo: init at 0.1.5
Date: Tue, 30 Sep 2025 11:07:34 +0000
Message-ID: <447450.patch.ca9ad858fb1e@nixpkgs.nixlore.dev>
In-Reply-To: <447450@nixpkgs.nixlore.dev>
References: <447450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447450/commits/ca9ad858fb1e16a5a7e22c43f3beb96251e43740
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/momonga/default.nix        | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/momonga/default.nix

diff --git a/pkgs/development/python-modules/momonga/default.nix b/pkgs/development/python-modules/momonga/default.nix
new file mode 100644
index 000000000000..d894d4f698e6
--- /dev/null
+++ b/pkgs/development/python-modules/momonga/default.nix
@@ -0,0 +1,39 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pyserial,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "momonga";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nbtk";
+    repo = "momonga";
+    tag = "v${version}";
+    hash = "sha256-sc81L71DJq+XiIYUSMH6knfaPfV7cng/Sp0ZTY6N7ZI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyserial
+  ];
+
+  pythonImportsCheck = [ "momonga" ];
+
+  # tests require access to the API
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/nbtk/momonga/releases/tag/${src.tag}";
+    description = "Python Route B Library: A Communicator for Low-voltage Smart Electric Energy Meters";
+    homepage = "https://github.com/nbtk/momonga";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb45c286334a..65f5c9b8bb8d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9602,6 +9602,8 @@ self: super: with self; {
 
   momepy = callPackage ../development/python-modules/momepy { };
 
+  momonga = callPackage ../development/python-modules/momonga { };
+
   monai = callPackage ../development/python-modules/monai { };
 
   monai-deploy = callPackage ../development/python-modules/monai-deploy { };
