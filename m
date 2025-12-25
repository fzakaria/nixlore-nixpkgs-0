From: "Chance Harrison" <7481945+ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unoconv: update patch
Date: Thu, 25 Dec 2025 07:44:13 +0000
Message-ID: <474026.patch.98c762fbdf62@nixpkgs.nixlore.dev>
In-Reply-To: <474026@nixpkgs.nixlore.dev>
References: <474026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474026/commits/98c762fbdf621325e9477ff343f132b49e97212a
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...mpatibility-fixes-for-very-old-LO-OO.patch | 37 ++++++-------------
 1 file changed, 12 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/un/unoconv/0001-Remove-compatibility-fixes-for-very-old-LO-OO.patch b/pkgs/by-name/un/unoconv/0001-Remove-compatibility-fixes-for-very-old-LO-OO.patch
index 25eaf0ab5f93..f392c1ee7fcb 100644
--- a/pkgs/by-name/un/unoconv/0001-Remove-compatibility-fixes-for-very-old-LO-OO.patch
+++ b/pkgs/by-name/un/unoconv/0001-Remove-compatibility-fixes-for-very-old-LO-OO.patch
@@ -1,14 +1,4 @@
-From 363d17cec4d097a8160926467db33978da4001cf Mon Sep 17 00:00:00 2001
-From: flakeuser <2792697+Jdogzz@users.noreply.github.com>
-Date: Wed, 17 Dec 2025 17:44:21 -0800
-Subject: [PATCH] Remove compatibility fixes for very old LO/OO.
-
----
- unoconv | 11 ++---------
- 1 file changed, 2 insertions(+), 9 deletions(-)
-
 diff --git a/unoconv b/unoconv
-index 6aa1bfa..ae2159f 100755
 --- a/unoconv
 +++ b/unoconv
 @@ -16,7 +16,6 @@
@@ -31,18 +21,15 @@ index 6aa1bfa..ae2159f 100755
                  if op.userProfile:
                      args.append("-env:UserInstallation=file://" + realpath(op.userProfile))
                  info(2, '%s listener arguments are %s.' % (product.ooName, args))
-@@ -1287,10 +1283,7 @@ def die(ret, msg=None):
-         if convertor.desktop.getCurrentFrame():
-             info(2, 'Trying to stop %s GUI listener.' % product.ooName)
-             try:
--                if product.ooName != "LibreOffice" or product.ooSetupVersion <= 3.3:
--                    subprocess.Popen([office.binary, "-headless", "-invisible", "-nocrashreport", "-nodefault", "-nofirststartwizard", "-nologo", "-norestore", "-unaccept=%s" % op.connection], env=os.environ)
--                else:
--                    subprocess.Popen([office.binary, "--headless", "--invisible", "--nocrashreport", "--nodefault", "--nofirststartwizard", "--nologo", "--norestore", "--unaccept=%s" % op.connection], env=os.environ)
-+                subprocess.Popen([office.binary, "--headless", "--invisible", "--nocrashreport", "--nodefault", "--nofirststartwizard", "--nologo", "--norestore", "--unaccept=%s" % op.connection], env=os.environ)
-                 ooproc.wait()
-                 info(2, '%s listener successfully disabled.' % product.ooName)
-             except Exception as e:
--- 
-2.51.2
-
+@@ -1228,10 +1224,7 @@ class Listener:
+             else:
+                 info(1, "Existing %s listener found, nothing to do." % product.ooName)
+                 return
+-            if product.ooName != "LibreOffice" or LooseVersion(product.ooSetupVersion) <= LooseVersion('3.3'):
+-                cmd = [office.binary, "-headless", "-invisible", "-nocrashreport", "-nodefault", "-nologo", "-nofirststartwizard", "-norestore", "-accept=%s" % op.connection]
+-            else:
+-                cmd = [office.binary, "--headless", "--invisible", "--nocrashreport", "--nodefault", "--nologo", "--nofirststartwizard", "--norestore", "--accept=%s" % op.connection]
++            cmd = [office.binary, "--headless", "--invisible", "--nocrashreport", "--nodefault", "--nologo", "--nofirststartwizard", "--norestore", "--accept=%s" % op.connection]
+ 
+             # The rationale for using subprocess.Popen is to be able to handle
+             # a SIGTERM signal below and properly terminate the started office
