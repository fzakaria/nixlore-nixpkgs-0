From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.subprocess4: init at 0.1.1
Date: Mon, 25 May 2026 18:49:28 +0000
Message-ID: <524141.patch.161b8c8d927b@nixpkgs.nixlore.dev>
In-Reply-To: <524141@nixpkgs.nixlore.dev>
References: <524141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524141/commits/161b8c8d927bdac6b7cae98d67e38eb7004ee45c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4b372b5f81c1fe27989c086610475f15dfb7599)
---
 .../python-modules/subprocess4/default.nix    | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/subprocess4/default.nix

diff --git a/pkgs/development/python-modules/subprocess4/default.nix b/pkgs/development/python-modules/subprocess4/default.nix
new file mode 100644
index 000000000000..4c69d925c060
--- /dev/null
+++ b/pkgs/development/python-modules/subprocess4/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "subprocess4";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "JasonGross";
+    repo = "subprocess4";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-On0mUc5DLktlaVSK/7VcEKRG1dnmYHNRSe149BnoIAk=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  pythonImportsCheck = [
+    "subprocess4"
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Python subprocess wrapper using os.wait4 to get resource usage";
+    homepage = "https://github.com/JasonGross/subprocess4";
+    changelog = "https://github.com/JasonGross/subprocess4/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    platforms = lib.platforms.unix; # require posix
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e1d8d39307c..182c49dac61f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19023,6 +19023,8 @@ self: super: with self; {
 
   subprocess-tee = callPackage ../development/python-modules/subprocess-tee { };
 
+  subprocess4 = callPackage ../development/python-modules/subprocess4 { };
+
   subunit = callPackage ../development/python-modules/subunit {
     inherit (pkgs) subunit cppunit check;
   };
