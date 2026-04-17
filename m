From: "chordtoll" <git@chordtoll.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pythonPackages.error-helper: init at 1.5
Date: Fri, 17 Apr 2026 02:49:37 +0000
Message-ID: <510770.patch.ce71e17b3794@nixpkgs.nixlore.dev>
In-Reply-To: <510770@nixpkgs.nixlore.dev>
References: <510770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510770/commits/ce71e17b37949c9664bd56e0053c0be2c0375877
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/error-helper/default.nix   | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/error-helper/default.nix

diff --git a/pkgs/development/python-modules/error-helper/default.nix b/pkgs/development/python-modules/error-helper/default.nix
new file mode 100644
index 000000000000..190beb8c66a3
--- /dev/null
+++ b/pkgs/development/python-modules/error-helper/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  hatchling,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "error_helper";
+  version = "1.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+
+    hash = "sha256-7kbzGmidsZzhoE5p9Ddjn6oDc+HUzkN02ykS0e0JodY=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  meta = {
+    changelog = "https://github.com/30350n/error_helper/releases/tag/v${finalAttrs.version}";
+    description = "Prints colorful error messages";
+    homepage = "https://github.com/30350n/error_helper";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chordtoll ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b60ae8d65aa4..529b4854e31b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5086,6 +5086,8 @@ self: super: with self; {
 
   eradicate = callPackage ../development/python-modules/eradicate { };
 
+  error-helper = callPackage ../development/python-modules/error-helper { };
+
   es-client = callPackage ../development/python-modules/es-client { };
 
   escapism = callPackage ../development/python-modules/escapism { };
