From: "chordtoll" <git@chordtoll.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] pythonPackages.mouser: init at 0.1.6
Date: Fri, 17 Apr 2026 02:49:35 +0000
Message-ID: <510770.patch.2cc9e0965222@nixpkgs.nixlore.dev>
In-Reply-To: <510770@nixpkgs.nixlore.dev>
References: <510770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510770/commits/2cc9e0965222cc1778233953373c7c82c695bb70
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mouser/default.nix         | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/mouser/default.nix

diff --git a/pkgs/development/python-modules/mouser/default.nix b/pkgs/development/python-modules/mouser/default.nix
new file mode 100644
index 000000000000..70a91a3a7dcc
--- /dev/null
+++ b/pkgs/development/python-modules/mouser/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  click,
+  requests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mouser";
+  version = "0.1.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-Fkxv9hRfUZ/GCWNySiPo+xB0EyK4k0oP6nLS4loRkyg=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    click
+    requests
+  ];
+
+  meta = {
+    changelog = "https://github.com/sparkmicro/mouser-api/releases/tag/${finalAttrs.version}";
+    description = "Python API for mouser.com";
+    homepage = "https://githib.com/sparkmicro/mouser-api/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      chordtoll
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39ede7b9e92e..02bfc228cca1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10230,6 +10230,8 @@ self: super: with self; {
 
   mouseinfo = callPackage ../development/python-modules/mouseinfo { };
 
+  mouser = callPackage ../development/python-modules/mouser { };
+
   moviepy = callPackage ../development/python-modules/moviepy { };
 
   moyopy = callPackage ../development/python-modules/moyopy { };
