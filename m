From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fortune: init at 1.1.2
Date: Sat, 27 Dec 2025 14:53:03 +0000
Message-ID: <474571.patch.6b54ed2540c7@nixpkgs.nixlore.dev>
In-Reply-To: <474571@nixpkgs.nixlore.dev>
References: <474571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474571/commits/6b54ed2540c76b7e6e1fd213ec089579f5a66312
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fortune/default.nix        | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/fortune/default.nix

diff --git a/pkgs/development/python-modules/fortune/default.nix b/pkgs/development/python-modules/fortune/default.nix
new file mode 100644
index 000000000000..10f858de1330
--- /dev/null
+++ b/pkgs/development/python-modules/fortune/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitea,
+  setuptools,
+}:
+let
+  version = "1.1.2";
+in
+buildPythonPackage {
+  pname = "fortune";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "jamesansley";
+    repo = "fortune";
+    tag = "v${version}";
+    hash = "sha256-XEWO1B+o0p7mpHprvbdBgfSQrqPuUTaotulcP3FS/Mg=";
+  };
+
+  build-system = [ setuptools ];
+
+  meta = {
+    description = "A rewrite of fortune in python";
+    mainProgram = "fortune";
+    homepage = "https://codeberg.org/jamesansley/fortune";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ arthsmn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be5c5af23f4f..5fa02f8eaa76 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5743,6 +5743,8 @@ self: super: with self; {
 
   fortiosapi = callPackage ../development/python-modules/fortiosapi { };
 
+  fortune = callPackage ../development/python-modules/fortune { };
+
   foundationdb = callPackage ../development/python-modules/foundationdb {
     inherit (pkgs) foundationdb;
   };
