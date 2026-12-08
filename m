From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.adidnsdump: init at 1.6.0
Date: Tue, 08 Dec 2026 18:12:55 +0000
Message-ID: <599517.patch.6c9274d8a4b5@nixpkgs.nixlore.dev>
In-Reply-To: <599517@nixpkgs.nixlore.dev>
References: <599517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599517/commits/6c9274d8a4b5ada5f84b6feaa66dc0e56db571d5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Active Directory Integrated DNS dumping by any authenticated user

https://github.com/dirkjanm/adidnsdump
---
 .../python-modules/adidnsdump/default.nix     | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/adidnsdump/default.nix

diff --git a/pkgs/development/python-modules/adidnsdump/default.nix b/pkgs/development/python-modules/adidnsdump/default.nix
new file mode 100644
index 000000000000..fb3651945dfc
--- /dev/null
+++ b/pkgs/development/python-modules/adidnsdump/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  impacket,
+  ldap3-ad-auth,
+  ldap3,
+  nix-update-script,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "adidnsdump";
+  version = "1.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dirkjanm";
+    repo = "adidnsdump";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9RUixcQ8l9EqHZQ3Hy+80AtLX+xZ7fdYcINMq7jCg70=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "1.5.0" "${finalAttrs.version}"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    impacket
+    ldap3
+    ldap3-ad-auth
+  ];
+
+  # Module has no test
+  doCheck = false;
+
+  pythonImportsCheck = [ "adidnsdump" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Active Directory Integrated DNS dumping by any authenticated user";
+    homepage = "https://github.com/dirkjanm/adidnsdump";
+    changelog = "https://github.com/dirkjanm/adidnsdump/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e7fd0811c60..cae058dcad4b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -105,6 +105,8 @@ self: super: with self; {
 
   adguardhome = callPackage ../development/python-modules/adguardhome { };
 
+  adidnsdump = callPackage ../development/python-modules/adidnsdump { };
+
   adios2 = toPythonModule (
     pkgs.adios2.override {
       python3Packages = self;
