From: "ktechmidas" <daniel@ktechmidas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.nmcli: init at 1.5.0
Date: Sat, 23 Aug 2025 10:46:35 +0000
Message-ID: <436160.patch.e91003d551ec@nixpkgs.nixlore.dev>
In-Reply-To: <436160@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160/commits/e91003d551ec2cda21eabc11025bd7454e7b7f5c
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nmcli/default.nix          | 42 +++++++++++++++++++
 .../python-modules/nmcli/nmcli-path.patch     | 11 +++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/nmcli/default.nix
 create mode 100644 pkgs/development/python-modules/nmcli/nmcli-path.patch

diff --git a/pkgs/development/python-modules/nmcli/default.nix b/pkgs/development/python-modules/nmcli/default.nix
new file mode 100644
index 000000000000..36cb2cf99b4c
--- /dev/null
+++ b/pkgs/development/python-modules/nmcli/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  replaceVars,
+  setuptools,
+  wheel,
+  networkmanager,
+}:
+
+buildPythonPackage rec {
+  pname = "nmcli";
+  version = "1.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ushiboy";
+    repo = "nmcli";
+    tag = "v${version}";
+    hash = "sha256-1gVj4WfTx1NcoyWA9OK5EyGze9hmrXV0Mq50C1S3bfM=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  patches = [
+    (replaceVars ./nmcli-path.patch {
+      nmcli = lib.getExe' networkmanager "nmcli";
+    })
+  ];
+
+  meta = {
+    description = "Python library for interacting with NetworkManager CLI";
+    homepage = "https://github.com/ushiboy/nmcli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ktechmidas ];
+    inherit (networkmanager.meta) platforms;
+    changelog = "https://github.com/ushiboy/nmcli/releases/tag/v${version}";
+  };
+}
diff --git a/pkgs/development/python-modules/nmcli/nmcli-path.patch b/pkgs/development/python-modules/nmcli/nmcli-path.patch
new file mode 100644
index 000000000000..13d39a649c8c
--- /dev/null
+++ b/pkgs/development/python-modules/nmcli/nmcli-path.patch
@@ -0,0 +1,11 @@
+--- a/nmcli/_system.py
++++ b/nmcli/_system.py
+@@ -43,7 +43,7 @@ class System:
+     def nmcli(self, parameters: CommandParameter) -> str:
+         if isinstance(parameters, str):
+             parameters = [parameters]
+-        c = ['sudo', 'nmcli'] if self._use_sudo else ['nmcli']
++        c = ['sudo', '@nmcli@'] if self._use_sudo else ['@nmcli@']
+         commands = c + parameters
+         try:
+             env = dict(os.environ, **{'LANG': self._lang})
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4128c2b6fc7..05eec95a75b4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10461,6 +10461,8 @@ self: super: with self; {
 
   nmapthon2 = callPackage ../development/python-modules/nmapthon2 { };
 
+  nmcli = callPackage ../development/python-modules/nmcli { };
+
   nnpdf = toPythonModule (pkgs.nnpdf.override { python3 = python; });
 
   noaa-coops = callPackage ../development/python-modules/noaa-coops { };
