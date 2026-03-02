From: "robert jakub" <rj@project2.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python31{3,4}.pkgs.maidenhead: init at 1.8.0
Date: Mon, 02 Mar 2026 18:16:50 +0000
Message-ID: <495906.patch.4779034ca66c@nixpkgs.nixlore.dev>
In-Reply-To: <495906@nixpkgs.nixlore.dev>
References: <495906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495906/commits/4779034ca66c7f1b65fa3dd397f925b3ff9d6ff3
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/maidenhead/default.nix     | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/maidenhead/default.nix

diff --git a/pkgs/development/python-modules/maidenhead/default.nix b/pkgs/development/python-modules/maidenhead/default.nix
new file mode 100644
index 000000000000..8df6ec31d471
--- /dev/null
+++ b/pkgs/development/python-modules/maidenhead/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "maidenhead";
+  version = "1.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "space-physics";
+    repo = "maidenhead";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rUZ/O8FJfJ/6Ck86HDTPFq2yjuu82NGR6IqWehHvG5c=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "maidenhead" ];
+
+  meta = {
+    description = "Simple, yet effective location hashing algorithm";
+    homepage = "https://github.com/space-physics/maidenhead";
+    changelog = "https://github.com/space-physics/maidenhead/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ robertjakub ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e27fb27d8d6..6830286e209b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9383,6 +9383,8 @@ self: super: with self; {
 
   mahotas = callPackage ../development/python-modules/mahotas { };
 
+  maidenhead = callPackage ../development/python-modules/maidenhead { };
+
   mail-parser = callPackage ../development/python-modules/mail-parser { };
 
   mailcap-fix = callPackage ../development/python-modules/mailcap-fix { };
