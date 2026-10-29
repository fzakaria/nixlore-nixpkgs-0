From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ezgb: init at 0.2.1
Date: Thu, 29 Oct 2026 09:19:55 +0000
Message-ID: <580432.patch.bc5a868334c0@nixpkgs.nixlore.dev>
In-Reply-To: <580432@nixpkgs.nixlore.dev>
References: <580432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580432/commits/bc5a868334c0ed51371726cbcdfbb4be9e5938cd
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ezgb/default.nix           | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/ezgb/default.nix

diff --git a/pkgs/development/python-modules/ezgb/default.nix b/pkgs/development/python-modules/ezgb/default.nix
new file mode 100644
index 000000000000..c8d0a1d39d1f
--- /dev/null
+++ b/pkgs/development/python-modules/ezgb/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchzip,
+  setuptools,
+  pygit2,
+  git-bug,
+  pytestCheckHook,
+  typing-extensions,
+  gitMinimal,
+  cacert,
+}:
+
+buildPythonPackage rec {
+  pname = "ezgb";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchzip {
+    url = "https://git.kernel.org/pub/scm/utils/ezgb/ezgb.git/snapshot/${version}.tar.gz";
+    hash = "sha256-qjVWX3tU+2VuuW70PGSKGpIINHI1wxHz/iRV26chD7E=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pygit2
+    git-bug
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    typing-extensions
+    git-bug
+    gitMinimal
+  ];
+
+  preCheck = ''
+    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
+  '';
+
+  meta = {
+    description = "Python library for listing, creating and updating git-bug issues without an external database";
+    homepage = "https://git.kernel.org/pub/scm/utils/ezgb/ezgb.git";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ feyorsh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eab2f0ed2098..646ccb143b2d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5886,6 +5886,8 @@ self: super: with self; {
 
   ezdxf = callPackage ../development/python-modules/ezdxf { };
 
+  ezgb = callPackage ../development/python-modules/ezgb { };
+
   ezodf = callPackage ../development/python-modules/ezodf { };
 
   ezyrb = callPackage ../development/python-modules/ezyrb { };
