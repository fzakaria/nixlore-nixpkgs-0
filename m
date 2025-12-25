From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opendp: init at 0.14.1
Date: Thu, 25 Dec 2025 02:35:55 +0000
Message-ID: <473986.patch.a09574a2d36b@nixpkgs.nixlore.dev>
In-Reply-To: <473986@nixpkgs.nixlore.dev>
References: <473986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473986/commits/a09574a2d36bc02a7afd4eac944646541d8eb5f6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/opendp/default.nix         | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/opendp/default.nix

diff --git a/pkgs/development/python-modules/opendp/default.nix b/pkgs/development/python-modules/opendp/default.nix
new file mode 100644
index 000000000000..c7375299bc28
--- /dev/null
+++ b/pkgs/development/python-modules/opendp/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-rust,
+  deprecated,
+}:
+
+buildPythonPackage rec {
+  pname = "opendp";
+  version = "0.14.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "opendp";
+    repo = "opendp";
+    tag = "v${version}";
+    hash = "sha256-k8VTOS0LOZ8ApwQ1XQkS7HJBTMRC6tssfE7RQwASZQQ=";
+  };
+
+  sourceRoot = "${src.name}/python";
+
+  build-system = [ setuptools-rust ];
+
+  dependencies = [ deprecated ];
+
+  pythonImportsCheck = [ "opendp" ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa3fbf20a8f3..bd21d607645e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11288,6 +11288,8 @@ self: super: with self; {
 
   opendal = callPackage ../development/python-modules/opendal { };
 
+  opendp = callPackage ../development/python-modules/opendp { };
+
   openerz-api = callPackage ../development/python-modules/openerz-api { };
 
   openevsewifi = callPackage ../development/python-modules/openevsewifi { };
