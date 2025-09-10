From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bpython: add passthru.updateScript
Date: Wed, 10 Sep 2025 17:03:55 +0000
Message-ID: <441822.patch.40acc6af1a14@nixpkgs.nixlore.dev>
In-Reply-To: <441822@nixpkgs.nixlore.dev>
References: <441822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441822/commits/40acc6af1a141e20c6a083ca683f4bfb47ce349d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bpython/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bpython/default.nix b/pkgs/development/python-modules/bpython/default.nix
index 4635e357d368..fc685f744b68 100644
--- a/pkgs/development/python-modules/bpython/default.nix
+++ b/pkgs/development/python-modules/bpython/default.nix
@@ -14,6 +14,7 @@
   setuptools,
   urwid,
   watchdog,
+  gitUpdater,
 }:
 
 buildPythonPackage rec {
@@ -24,7 +25,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "bpython";
     repo = "bpython";
-    tag = version;
+    tag = "${version}-release";
     hash = "sha256-p5+IQiHNRRazqr+WRdx3Yw+ImG25tdZGLXvMf7woD9w=";
   };
 
@@ -63,6 +64,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "bpython" ];
 
+  passthru.updateScript = gitUpdater {
+    rev-suffix = "-release";
+  };
+
   meta = with lib; {
     changelog = "https://github.com/bpython/bpython/blob/${src.tag}/CHANGELOG.rst";
     description = "Fancy curses interface to the Python interactive interpreter";
