From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ldap3-ad-auth: init at 0.1.1
Date: Mon, 09 Nov 2026 09:28:53 +0000
Message-ID: <585334.patch.6cc57bb8c6dd@nixpkgs.nixlore.dev>
In-Reply-To: <585334@nixpkgs.nixlore.dev>
References: <585334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585334/commits/6cc57bb8c6ddd2d9590f8aa7f48de220203bd394
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Protected AD LDAP authentication for ldap3

https://pypi.org/project/ldap3-ad-auth
---
 .../python-modules/ldap3-ad-auth/default.nix  | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/ldap3-ad-auth/default.nix

diff --git a/pkgs/development/python-modules/ldap3-ad-auth/default.nix b/pkgs/development/python-modules/ldap3-ad-auth/default.nix
new file mode 100644
index 000000000000..34156d07b176
--- /dev/null
+++ b/pkgs/development/python-modules/ldap3-ad-auth/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  impacket,
+  ldap3,
+  nix-update-script,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ldap3-ad-auth";
+  version = "0.1.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "ldap3_ad_auth";
+    inherit (finalAttrs) version;
+    hash = "sha256-2z6/xApwr5Vz59FJMzF9T3WlFyfU/HWNo8RnOALTjOA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    impacket
+    ldap3
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "ldap3_ad_auth" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Protected AD LDAP authentication for ldap3";
+    homepage = "https://pypi.org/project/ldap3-ad-auth";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d3faa582da1d..c7cbc8a3dd18 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9568,6 +9568,8 @@ self: super: with self; {
 
   ldap3 = callPackage ../development/python-modules/ldap3 { };
 
+  ldap3-ad-auth = callPackage ../development/python-modules/ldap3-ad-auth { };
+
   ldap3-bleeding-edge = callPackage ../development/python-modules/ldap3-bleeding-edge { };
 
   ldapdomaindump = callPackage ../development/python-modules/ldapdomaindump { };
