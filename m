From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fail2ban: switch to pyproject
Date: Wed, 20 May 2026 21:00:13 +0000
Message-ID: <522379.patch.a9a0855451b6@nixpkgs.nixlore.dev>
In-Reply-To: <522379@nixpkgs.nixlore.dev>
References: <522379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522379/commits/a9a0855451b694f865fd275957136e5f83f2fe37
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fail2ban/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fa/fail2ban/package.nix b/pkgs/by-name/fa/fail2ban/package.nix
index 4c615a737eaf..1060a01ea898 100644
--- a/pkgs/by-name/fa/fail2ban/package.nix
+++ b/pkgs/by-name/fa/fail2ban/package.nix
@@ -11,12 +11,12 @@
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "fail2ban";
   version = "1.1.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fail2ban";
     repo = "fail2ban";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-0xPNhbu6/p/cbHOr5Y+PXbMbt5q/S13S5100ZZSdylE=";
   };
 
@@ -35,16 +35,16 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     (builtins.any lib.id)
   ]) [ "doc" ];
 
+  build-system = [ python3.pkgs.setuptools ];
+
   nativeBuildInputs = [ installShellFiles ];
 
-  pythonPath =
+  dependencies =
     with python3.pkgs;
-    lib.optionals stdenv.hostPlatform.isLinux [
+    [ distutils ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
       systemd-python
       pyinotify
-
-      # https://github.com/fail2ban/fail2ban/issues/3787, remove it in the next release
-      setuptools
     ];
 
   preConfigure = ''
