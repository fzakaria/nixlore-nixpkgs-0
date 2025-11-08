From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.standard-crypt: init at 3.13.0
Date: Sat, 08 Nov 2025 18:17:38 +0000
Message-ID: <459829.patch.78dc675e0626@nixpkgs.nixlore.dev>
In-Reply-To: <459829@nixpkgs.nixlore.dev>
References: <459829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459829/commits/78dc675e06267c2d192807b7c1d05cdaef26f4c7
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/standard-crypt/default.nix | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  3 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/standard-crypt/default.nix

diff --git a/pkgs/development/python-modules/standard-crypt/default.nix b/pkgs/development/python-modules/standard-crypt/default.nix
new file mode 100644
index 000000000000..136d7a8b0167
--- /dev/null
+++ b/pkgs/development/python-modules/standard-crypt/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  deprecated-crypt-alternative,
+  unittestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "standard-crypt";
+  version = "3.13.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "youknowone";
+    repo = "python-deadlib";
+    tag = "v${version}";
+    hash = "sha256-vhGFTd1yXL4Frqli5D1GwOatwByDjvcP8sxgkdu6Jqg=";
+  };
+
+  sourceRoot = "${src.name}/crypt";
+
+  build-system = [ setuptools ];
+
+  dependencies = [ deprecated-crypt-alternative ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  meta = {
+    description = "python crypt module - removed from standard library in 3.13";
+    homepage = "https://github.com/youknowone/python-deadlib";
+    license = lib.licenses.psfl;
+    maintainers = [ lib.maintainers.quantenzitrone ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 80c5246ff599..0d2176a3b772 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17781,6 +17781,9 @@ self: super: with self; {
   standard-chunk =
     if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-chunk { } else null;
 
+  standard-crypt =
+    if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-crypt { } else null;
+
   standard-imghdr =
     if pythonAtLeast "3.13" then
       callPackage ../development/python-modules/standard-imghdr { }
