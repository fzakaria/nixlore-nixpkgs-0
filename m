From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/43] mu-repo: migrate to by-name
Date: Mon, 11 May 2026 22:16:01 +0000
Message-ID: <519173.patch.3b4889f967ae@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/3b4889f967ae11e1804d3715ac973d489df09df2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mu-repo/default.nix | 44 ----------------------
 pkgs/by-name/mu/mu-repo/package.nix        | 43 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 43 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/applications/misc/mu-repo/default.nix
 create mode 100644 pkgs/by-name/mu/mu-repo/package.nix

diff --git a/pkgs/applications/misc/mu-repo/default.nix b/pkgs/applications/misc/mu-repo/default.nix
deleted file mode 100644
index 8948f9317f54..000000000000
--- a/pkgs/applications/misc/mu-repo/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  pytestCheckHook,
-  git,
-  testers,
-  mu-repo,
-}:
-
-buildPythonApplication rec {
-  pname = "mu-repo";
-  version = "1.9.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "fabioz";
-    repo = "mu-repo";
-    tag = "mu_repo_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-aSRf0B/skoZLsn4dykWOFKVNtHYCsD9RtZ1frHDrcJU=";
-  };
-
-  dependencies = [ git ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    git
-  ];
-
-  disabledTests = [ "test_action_diff" ];
-
-  passthru.tests.version = testers.testVersion {
-    package = mu-repo;
-  };
-
-  meta = {
-    description = "Tool to help in dealing with multiple git repositories";
-    homepage = "http://fabioz.github.io/mu-repo/";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ sikmir ];
-    mainProgram = "mu";
-  };
-}
diff --git a/pkgs/by-name/mu/mu-repo/package.nix b/pkgs/by-name/mu/mu-repo/package.nix
new file mode 100644
index 000000000000..99f52a5901b3
--- /dev/null
+++ b/pkgs/by-name/mu/mu-repo/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  git,
+  testers,
+  mu-repo,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "mu-repo";
+  version = "1.9.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "fabioz";
+    repo = "mu-repo";
+    tag = "mu_repo_${lib.replaceStrings [ "." ] [ "_" ] version}";
+    hash = "sha256-aSRf0B/skoZLsn4dykWOFKVNtHYCsD9RtZ1frHDrcJU=";
+  };
+
+  dependencies = [ git ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    git
+  ];
+
+  disabledTests = [ "test_action_diff" ];
+
+  passthru.tests.version = testers.testVersion {
+    package = mu-repo;
+  };
+
+  meta = {
+    description = "Tool to help in dealing with multiple git repositories";
+    homepage = "http://fabioz.github.io/mu-repo/";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ sikmir ];
+    mainProgram = "mu";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c94b5bcd77f7..16f92db11ff8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9671,8 +9671,6 @@ with pkgs;
 
   mpvScripts = callPackage ../by-name/mp/mpv/scripts.nix { };
 
-  mu-repo = python3Packages.callPackage ../applications/misc/mu-repo { };
-
   murmur =
     (callPackages ../applications/networking/mumble {
       avahi = avahi-compat;
