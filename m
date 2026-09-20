From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slskd-api: init at 0.2.4
Date: Sun, 20 Sep 2026 00:38:49 +0000
Message-ID: <565090.patch.0de2a917712d@nixpkgs.nixlore.dev>
In-Reply-To: <565090@nixpkgs.nixlore.dev>
References: <565090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565090/commits/0de2a917712d21e0439ecb23b6d0981f7358b065
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slskd-api/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/slskd-api/default.nix

diff --git a/pkgs/development/python-modules/slskd-api/default.nix b/pkgs/development/python-modules/slskd-api/default.nix
new file mode 100644
index 000000000000..eddd7a844ada
--- /dev/null
+++ b/pkgs/development/python-modules/slskd-api/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  python,
+}:
+
+buildPythonPackage rec {
+  pname = "slskd-api";
+  version = "0.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bigoulours";
+    repo = "slskd-python-api";
+    tag = "v${version}";
+    hash = "sha256-rEfBT13NutwCfrWcxQf67rhtmxlB8Ws6RY8fObidSs8=";
+  };
+
+  build-system = with python.pkgs; [
+    setuptools
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "setup_requires = [\"setuptools-git-versioning\"]," "version = \"${version}\","
+  '';
+
+  dependencies = with python.pkgs; [
+    requests
+  ];
+
+  pythonImportsCheck = [ "slskd_api" ];
+
+  meta = {
+    homepage = "https://github.com/bigoulours/slskd-python-api";
+    description = "Python API client for the Soulseek file sharing network (slskd).";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ azban ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4c63e32eba85..ac329d0d3ca2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19198,6 +19198,8 @@ self: super: with self; {
 
   slpp = callPackage ../development/python-modules/slpp { };
 
+  slskd-api = callPackage ../development/python-modules/slskd-api { };
+
   slugid = callPackage ../development/python-modules/slugid { };
 
   sly = callPackage ../development/python-modules/sly { };
