From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git{Minimal,SVN,Full,-doc}: move to by-name
Date: Sun, 27 Sep 2026 09:37:42 +0000
Message-ID: <567404.patch.f69517f2e45a@nixpkgs.nixlore.dev>
In-Reply-To: <567404@nixpkgs.nixlore.dev>
References: <567404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567404/commits/f69517f2e45a74e0c1b5f136dacd6a209a0f24be
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For gitMinimal, gitSVN and gitFull, allow arbitrary arguments to be
passed through to the underlying `git` function, to maintain the
existing override interface provided by those packages.
---
 pkgs/by-name/gi/git-doc/package.nix    | 11 ++++++++
 pkgs/by-name/gi/gitFull/package.nix    | 11 ++++++++
 pkgs/by-name/gi/gitMinimal/package.nix | 23 +++++++++++++++++
 pkgs/by-name/gi/gitSVN/package.nix     |  1 +
 pkgs/top-level/all-packages.nix        | 35 --------------------------
 5 files changed, 46 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/gi/git-doc/package.nix
 create mode 100644 pkgs/by-name/gi/gitFull/package.nix
 create mode 100644 pkgs/by-name/gi/gitMinimal/package.nix
 create mode 100644 pkgs/by-name/gi/gitSVN/package.nix

diff --git a/pkgs/by-name/gi/git-doc/package.nix b/pkgs/by-name/gi/git-doc/package.nix
new file mode 100644
index 000000000000..dd440383ce1a
--- /dev/null
+++ b/pkgs/by-name/gi/git-doc/package.nix
@@ -0,0 +1,11 @@
+{ gitFull, lib }:
+if gitFull ? doc then
+  lib.addMetaAttrs {
+    description = "Additional documentation for Git";
+    longDescription = ''
+      This package contains additional documentation (HTML and text files) that
+      are referenced in the man pages of Git.
+    '';
+  } gitFull.doc
+else
+  throw "'git-doc' can't be evaluated as 'gitFull doesn't expose a 'doc' attribute"
diff --git a/pkgs/by-name/gi/gitFull/package.nix b/pkgs/by-name/gi/gitFull/package.nix
new file mode 100644
index 000000000000..c33ab1adfb43
--- /dev/null
+++ b/pkgs/by-name/gi/gitFull/package.nix
@@ -0,0 +1,11 @@
+{ git, stdenv, ... }@args:
+git.override (
+  {
+    svnSupport = stdenv.buildPlatform == stdenv.hostPlatform;
+    guiSupport = true;
+    sendEmailSupport = stdenv.buildPlatform == stdenv.hostPlatform;
+    withSsh = true;
+    withLibsecret = !stdenv.hostPlatform.isDarwin;
+  }
+  // removeAttrs args [ "git" ]
+)
diff --git a/pkgs/by-name/gi/gitMinimal/package.nix b/pkgs/by-name/gi/gitMinimal/package.nix
new file mode 100644
index 000000000000..931480933200
--- /dev/null
+++ b/pkgs/by-name/gi/gitMinimal/package.nix
@@ -0,0 +1,23 @@
+{
+  git,
+  stdenv,
+  curl,
+  curlMinimal,
+  ...
+}@args:
+git.override (
+  {
+    withManual = false;
+    osxkeychainSupport = false;
+    pythonSupport = false;
+    perlSupport = false;
+    rustSupport = false; # Needed for bootstrap
+    withpcre2 = false;
+    curl = if stdenv.hostPlatform.isFreeBSD then curlMinimal else curl; # Needed for FreeBSD bootstrap
+  }
+  // removeAttrs args [
+    "git"
+    "curl"
+    "curlMinimal"
+  ]
+)
diff --git a/pkgs/by-name/gi/gitSVN/package.nix b/pkgs/by-name/gi/gitSVN/package.nix
new file mode 100644
index 000000000000..5841c7310ecf
--- /dev/null
+++ b/pkgs/by-name/gi/gitSVN/package.nix
@@ -0,0 +1 @@
+{ git, ... }@args: git.override ({ svnSupport = true; } // removeAttrs args [ "git" ])
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cce505519d7..92eb77d4ae00 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1047,41 +1047,6 @@ with pkgs;
 
   ### APPLICATIONS/VERSION-MANAGEMENT
 
-  # The full-featured Git.
-  gitFull = git.override {
-    svnSupport = stdenv.buildPlatform == stdenv.hostPlatform;
-    guiSupport = true;
-    sendEmailSupport = stdenv.buildPlatform == stdenv.hostPlatform;
-    withSsh = true;
-    withLibsecret = !stdenv.hostPlatform.isDarwin;
-  };
-
-  # Git with SVN support, but without GUI.
-  gitSVN = lowPrio (git.override { svnSupport = true; });
-
-  git-doc =
-    # doc attribute is not present at least for pkgsLLVM
-    if (gitFull ? doc) then
-      lib.addMetaAttrs {
-        description = "Additional documentation for Git";
-        longDescription = ''
-          This package contains additional documentation (HTML and text files) that
-          is referenced in the man pages of Git.
-        '';
-      } gitFull.doc
-    else
-      throw "'git-doc' can't be evaluated as 'gitFull' does not expose 'doc' attribute";
-
-  gitMinimal = git.override {
-    withManual = false;
-    osxkeychainSupport = false;
-    pythonSupport = false;
-    perlSupport = false;
-    rustSupport = false; # Needed for bootstrap
-    withpcre2 = false;
-    curl = if stdenv.hostPlatform.isFreeBSD then curlMinimal else curl; # Needed for FreeBSD bootstrap
-  };
-
   bump2version = with python3Packages; toPythonApplication bump2version;
 
   datalad = with python3Packages; toPythonApplication datalad;
