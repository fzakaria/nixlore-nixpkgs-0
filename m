From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-annex-remote-dbx: move to by-name
Date: Fri, 22 May 2026 00:25:40 +0000
Message-ID: <522850.patch.feeefe497dd1@nixpkgs.nixlore.dev>
In-Reply-To: <522850@nixpkgs.nixlore.dev>
References: <522850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522850/commits/feeefe497dd14208f8fd87128e05bc3921819605
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-annex-remote-dbx/default.nix          | 38 -------------------
 .../gi/git-annex-remote-dbx/package.nix       | 34 +++++++++++++++++
 pkgs/top-level/all-packages.nix               | 10 -----
 3 files changed, 34 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/applications/version-management/git-annex-remote-dbx/default.nix
 create mode 100644 pkgs/by-name/gi/git-annex-remote-dbx/package.nix

diff --git a/pkgs/applications/version-management/git-annex-remote-dbx/default.nix b/pkgs/applications/version-management/git-annex-remote-dbx/default.nix
deleted file mode 100644
index 01467e9e713c..000000000000
--- a/pkgs/applications/version-management/git-annex-remote-dbx/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  setuptools,
-  dropbox,
-  annexremote,
-  humanfriendly,
-}:
-
-buildPythonApplication (finalAttrs: {
-  pname = "git-annex-remote-dbx";
-  version = "1.0.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "montag451";
-    repo = "git-annex-remote-dbx";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-a1mCLFd9fykzX3BxQBsOe6oPUzQjAzyfxExFlXCOAvQ=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    dropbox
-    annexremote
-    humanfriendly
-  ];
-
-  meta = {
-    description = "Git-annex special remote for Dropbox";
-    homepage = "https://pypi.org/project/git-annex-remote-dbx/";
-    license = lib.licenses.mit;
-    mainProgram = "git-annex-remote-dbx";
-    maintainers = with lib.maintainers; [ matthiasbeyer ];
-  };
-})
diff --git a/pkgs/by-name/gi/git-annex-remote-dbx/package.nix b/pkgs/by-name/gi/git-annex-remote-dbx/package.nix
new file mode 100644
index 000000000000..60870c18602a
--- /dev/null
+++ b/pkgs/by-name/gi/git-annex-remote-dbx/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "git-annex-remote-dbx";
+  version = "1.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "montag451";
+    repo = "git-annex-remote-dbx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a1mCLFd9fykzX3BxQBsOe6oPUzQjAzyfxExFlXCOAvQ=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    dropbox
+    annexremote
+    humanfriendly
+  ];
+
+  meta = {
+    description = "Git-annex special remote for Dropbox";
+    homepage = "https://pypi.org/project/git-annex-remote-dbx/";
+    license = lib.licenses.mit;
+    mainProgram = "git-annex-remote-dbx";
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e68ebfb65b8a..cd2da847d47d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1153,16 +1153,6 @@ with pkgs;
 
   github-cli = gh;
 
-  git-annex-remote-dbx = callPackage ../applications/version-management/git-annex-remote-dbx {
-    inherit (python3Packages)
-      buildPythonApplication
-      setuptools
-      dropbox
-      annexremote
-      humanfriendly
-      ;
-  };
-
   git-credential-manager = callPackage ../applications/version-management/git-credential-manager { };
 
   git-credential-aol = callPackage ../by-name/gi/git-credential-email/git-credential-aol { };
