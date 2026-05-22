From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-annex-remote-dbx: switch to pyproject
Date: Fri, 22 May 2026 00:25:39 +0000
Message-ID: <522850.patch.7bed4525edbd@nixpkgs.nixlore.dev>
In-Reply-To: <522850@nixpkgs.nixlore.dev>
References: <522850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522850/commits/7bed4525edbd243ad1203900fccfd1a95a7ab747
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-annex-remote-dbx/default.nix          | 21 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/version-management/git-annex-remote-dbx/default.nix b/pkgs/applications/version-management/git-annex-remote-dbx/default.nix
index 7744598f1566..01467e9e713c 100644
--- a/pkgs/applications/version-management/git-annex-remote-dbx/default.nix
+++ b/pkgs/applications/version-management/git-annex-remote-dbx/default.nix
@@ -1,23 +1,28 @@
 {
   lib,
   buildPythonApplication,
-  fetchPypi,
+  fetchFromGitHub,
+  setuptools,
   dropbox,
   annexremote,
   humanfriendly,
 }:
 
-buildPythonApplication rec {
+buildPythonApplication (finalAttrs: {
   pname = "git-annex-remote-dbx";
   version = "1.0.3";
-  format = "setuptools";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "5b6f8025ed1e9877f06882ddbd81f701a8e094647ab97595e2afc09016835a7c";
+  src = fetchFromGitHub {
+    owner = "montag451";
+    repo = "git-annex-remote-dbx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a1mCLFd9fykzX3BxQBsOe6oPUzQjAzyfxExFlXCOAvQ=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     dropbox
     annexremote
     humanfriendly
@@ -30,4 +35,4 @@ buildPythonApplication rec {
     mainProgram = "git-annex-remote-dbx";
     maintainers = with lib.maintainers; [ matthiasbeyer ];
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 830b0307bcb4..e68ebfb65b8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1156,6 +1156,7 @@ with pkgs;
   git-annex-remote-dbx = callPackage ../applications/version-management/git-annex-remote-dbx {
     inherit (python3Packages)
       buildPythonApplication
+      setuptools
       dropbox
       annexremote
       humanfriendly
