From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] mu-repo: migrate to by-name
Date: Sun, 07 Jun 2026 23:08:20 +0000
Message-ID: <529310.patch.84f3d12f5bcf@nixpkgs.nixlore.dev>
In-Reply-To: <529310@nixpkgs.nixlore.dev>
References: <529310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529310/commits/84f3d12f5bcfa17f14822a4b6111da6400c02533
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mu-repo/default.nix | 43 ----------------------
 pkgs/by-name/mu/mu-repo/package.nix        | 43 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 43 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/misc/mu-repo/default.nix
 create mode 100644 pkgs/by-name/mu/mu-repo/package.nix

diff --git a/pkgs/applications/misc/mu-repo/default.nix b/pkgs/applications/misc/mu-repo/default.nix
deleted file mode 100644
index 99f52a5901b3..000000000000
--- a/pkgs/applications/misc/mu-repo/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  git,
-  testers,
-  mu-repo,
-}:
-
-python3Packages.buildPythonApplication rec {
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
-    python3Packages.pytestCheckHook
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
index 000000000000..9dc5e67e2e07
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
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "mu-repo";
+  version = "1.9.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "fabioz";
+    repo = "mu-repo";
+    tag = "mu_repo_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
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
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a470a17d01d..6f4e9af917c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9423,8 +9423,6 @@ with pkgs;
 
   mpvScripts = callPackage ../by-name/mp/mpv/scripts.nix { };
 
-  mu-repo = callPackage ../applications/misc/mu-repo { };
-
   murmur =
     (callPackages ../applications/networking/mumble {
       avahi = avahi-compat;
