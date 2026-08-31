From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unoconv: patch to work with newest libreoffice, use tag in src
Date: Mon, 31 Aug 2026 00:27:45 +0000
Message-ID: <558206.patch.efde171ad706@nixpkgs.nixlore.dev>
In-Reply-To: <558206@nixpkgs.nixlore.dev>
References: <558206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558206/commits/efde171ad7062ac2efd04301c6ea95b9126679a0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unoconv/package.nix           |  7 +++-
 .../remove-unohelper-absolutize-usage.diff    | 40 +++++++++++++++++++
 2 files changed, 45 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/un/unoconv/remove-unohelper-absolutize-usage.diff

diff --git a/pkgs/by-name/un/unoconv/package.nix b/pkgs/by-name/un/unoconv/package.nix
index d1965cbaeaf4..680daca38303 100644
--- a/pkgs/by-name/un/unoconv/package.nix
+++ b/pkgs/by-name/un/unoconv/package.nix
@@ -16,11 +16,14 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "unoconv";
     repo = "unoconv";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     sha256 = "1akx64686in8j8arl6vsgp2n3bv770q48pfv283c6fz6wf9p8fvr";
   };
 
-  patches = [ ./0001-Remove-compatibility-fixes-for-very-old-LO-OO.patch ];
+  patches = [
+    ./0001-Remove-compatibility-fixes-for-very-old-LO-OO.patch
+    ./remove-unohelper-absolutize-usage.diff
+  ];
 
   nativeBuildInputs = [
     asciidoc
diff --git a/pkgs/by-name/un/unoconv/remove-unohelper-absolutize-usage.diff b/pkgs/by-name/un/unoconv/remove-unohelper-absolutize-usage.diff
new file mode 100644
index 000000000000..e6fcc86f723e
--- /dev/null
+++ b/pkgs/by-name/un/unoconv/remove-unohelper-absolutize-usage.diff
@@ -0,0 +1,40 @@
+diff --git a/unoconv b/unoconv
+index 6aa1bfa..0e53113 100755
+--- a/unoconv
++++ b/unoconv
+@@ -1000,7 +1000,7 @@ class Convertor:
+                 inputurl = 'private:stream'
+             else:
+                 if os.path.exists(inputfn):
+-                    inputurl = unohelper.absolutize(self.cwd, unohelper.systemPathToFileUrl(inputfn))
++                    inputurl = pyuno.absolutize(self.cwd, unohelper.systemPathToFileUrl(inputfn))
+                 else:
+                     inputurl = inputfn
+             document = self.desktop.loadComponentFromURL( inputurl , "_blank", 0, inputprops )
+@@ -1014,7 +1014,7 @@ class Convertor:
+                 if os.path.exists(op.template):
+                     info(1, "Template file: %s" % op.template)
+                     templateprops = UnoProps(OverwriteStyles=True)
+-                    templateurl = unohelper.absolutize(self.cwd, unohelper.systemPathToFileUrl(op.template))
++                    templateurl = pyuno.absolutize(self.cwd, unohelper.systemPathToFileUrl(op.template))
+                     document.StyleFamilies.loadStylesFromURL(templateurl, templateprops)
+                 else:
+                     print('unoconv: template file `%s\' does not exist.' % op.template, file=sys.stderr)
+@@ -1157,7 +1157,7 @@ class Convertor:
+                 else:
+                     outputfn = realpath(inbase + os.extsep + outputfmt.extension)
+ 
+-                outputurl = unohelper.absolutize( self.cwd, unohelper.systemPathToFileUrl(outputfn) )
++                outputurl = pyuno.absolutize( self.cwd, unohelper.systemPathToFileUrl(outputfn) )
+ 
+             info(1, "Output file: %s" % outputurl)
+ 
+@@ -1376,7 +1376,7 @@ if __name__ == '__main__':
+         office_environ(of)
+ #       debug_office()
+         try:
+-            import uno, unohelper
++            import pyuno, uno, unohelper
+             office = of
+             break
+         except:
