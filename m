From: "artem" <artem@horizoninvestments.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Python3Packages.darkgraylib: init at 2.4.0
Date: Thu, 23 Oct 2025 00:40:44 +0000
Message-ID: <454728.patch.10d795d194d2@nixpkgs.nixlore.dev>
In-Reply-To: <454728@nixpkgs.nixlore.dev>
References: <454728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454728/commits/10d795d194d287cfbcef10467a733bf09800d74d
X-GitHub-Login: hackeryarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/darkgraylib/default.nix    | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/darkgraylib/default.nix

diff --git a/pkgs/development/python-modules/darkgraylib/default.nix b/pkgs/development/python-modules/darkgraylib/default.nix
new file mode 100644
index 000000000000..7dc018bc1bf2
--- /dev/null
+++ b/pkgs/development/python-modules/darkgraylib/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  # dependencies
+  toml,
+}:
+
+buildPythonPackage rec {
+  pname = "darkgraylib";
+  version = "2.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "akaihola";
+    repo = "darkgraylib";
+    tag = "v${version}";
+    hash = "sha256-C5uIHtjrle+HS8gqxAw6pAB1rLN2WL47Aa/MwuvZc6w=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    toml
+  ];
+
+  meta = {
+    homepage = "https://github.com/akaihola/darkgraylib";
+    description = "Common library for darker and graylint";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ hackeryarn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 57a9b0966e50..7b2cb34cfb1c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3308,6 +3308,8 @@ self: super: with self; {
 
   darkdetect = callPackage ../development/python-modules/darkdetect { };
 
+  darkgraylib = callPackage ../development/python-modules/darkgraylib { };
+
   dartsim = toPythonModule (
     pkgs.dartsim.override {
       pythonSupport = true;
