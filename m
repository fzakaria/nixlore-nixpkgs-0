From: "Holiu618" <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hplip: 3.26.4 -> 3.26.6, fix build
Date: Sat, 17 Oct 2026 16:19:11 +0000
Message-ID: <575319.patch.950cb897dddf@nixpkgs.nixlore.dev>
In-Reply-To: <575319@nixpkgs.nixlore.dev>
References: <575319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575319/commits/950cb897dddf4ed47cb7fefc6858f3bf5e458f5b
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hplip/package.nix             | 24 ++++++-----
 .../hp/hplip/remove-imageprocessor.patch      | 43 +++++++++++++++++++
 2 files changed, 56 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/hp/hplip/remove-imageprocessor.patch

diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index 39b48252502c..7e220045e86d 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -36,21 +36,21 @@
 let
 
   pname = "hplip";
-  version = "3.26.4";
+  version = "3.26.6";
 
   src = fetchurl {
     url = "mirror://sourceforge/hplip/hplip-${version}.tar.gz";
-    hash = "sha256-ucYSUnVPNbSiNzlsqJYeez4MVtt21mpnEre/PjDmlGM=";
+    hash = "sha256-X7IjWpy27AfLR4bEBmsVE1nDATJNVKqr9prn7vNWBrM=";
   };
 
   plugin = fetchurl {
-    url = "https://developers.hp.com/sites/default/files/2026-05/hplip-${version}-plugin.run";
+    url = "https://developers.hp.com/sites/default/files/2026-09/hplip-${version}-plugin.run";
     # HTTP 403 otherwise
     curlOptsList = [
       "--user-agent"
       "Mozilla/5.0 Gecko/20100101 Firefox/150.0"
     ];
-    hash = "sha256-GZ94+K9/NolNcYDpCQljziVQp17HAfikujdmWpdG/fA=";
+    hash = "sha256-u4MHEr+sxFZ+hxRSLxNZp0nfNEeGJWyFE+3t8+lFUyU=";
   };
 
   hplipState = replaceVars ./hplip.state {
@@ -76,6 +76,13 @@ let
     "arm64"
   ];
 
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${net-tools}/bin"
+  ];
+
 in
 
 python3Packages.buildPythonApplication {
@@ -130,7 +137,6 @@ python3Packages.buildPythonApplication {
       usbutils
       dbus-python
       distro
-      distutils
     ]
     ++ lib.optionals withQt5 [
       pyqt5
@@ -154,10 +160,7 @@ python3Packages.buildPythonApplication {
     ./gcc-compatability.patch
 
     # Remove all ImageProcessor functionality since that is closed source
-    (fetchurl {
-      url = "https://web.archive.org/web/20230226174550/https://sources.debian.org/data/main/h/hplip/3.22.10+dfsg0-1/debian/patches/0028-Remove-ImageProcessor-binary-installs.patch";
-      hash = "sha256-tNYccuwrcx5WCe7ULk8r8J6MVcUytGspiW64zAvO0qI=";
-    })
+    ./remove-imageprocessor.patch
     # Python 3.14 removed urllib.request.URLopener. Remove references to it until
     # upstream updates the code accordingly.
     # See https://bugs.launchpad.net/hplip/+bug/2115046 and
@@ -331,10 +334,9 @@ python3Packages.buildPythonApplication {
       ${if withQt5 then "makeQtWrapper" else "makeWrapper"} "$py" "$bin" \
           --prefix PATH ':' "$program_PATH" \
           --set PYTHONNOUSERSITE "true" \
-          $makeWrapperArgs "''${gappsWrapperArgs[@]}"
+          ${lib.escapeShellArgs makeWrapperArgs}
     done
   '';
-
   postFixup = ''
     substituteInPlace $out/etc/hp/hplip.conf --replace /usr $out
     # Patch udev rules:
diff --git a/pkgs/by-name/hp/hplip/remove-imageprocessor.patch b/pkgs/by-name/hp/hplip/remove-imageprocessor.patch
new file mode 100644
index 000000000000..7ef43dfa3928
--- /dev/null
+++ b/pkgs/by-name/hp/hplip/remove-imageprocessor.patch
@@ -0,0 +1,43 @@
+diff --git a/Makefile.am b/Makefile.am
+index ccd4eff..4bdf027 100644
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -179,7 +179,7 @@ if !HPLIP_CLASS_DRIVER
+ dist_hplip_SCRIPTS = hpssd.py __init__.py hpdio.py
+ endif #HPLIP_CLASS_DRIVER
+ 
+-dist_noinst_DATA += prnt/drv/hpijs.drv.in.template prnt/drv/hpcups.drv.in.template prnt/hpcups/libImageProcessor-x86_64.so prnt/hpcups/libImageProcessor-x86_32.so
++dist_noinst_DATA += prnt/drv/hpijs.drv.in.template prnt/drv/hpcups.drv.in.template
+ 
+ dist_noinst_DATA += prnt/ipp-usb/HPLIP.conf
+ dist_noinst_SCRIPTS += dat2drv.py install.py  hplip-install init-suse-firewall init-iptables-firewall class_rpm_build.sh hplipclassdriver.spec createPPD.sh Makefile_dat2drv hpijs-drv
+@@ -605,7 +605,7 @@ hpcups_SOURCES = prnt/hpcups/HPCupsFilter.cpp prnt/hpcups/HPCupsFilter.h prnt/hp
+ hpcups_CPPFLAGS = -I$(srcdir)/prnt/hpcups -I$(srcdir)/prnt -I$(srcdir)/common -D_GNU_SOURCE
+ hpcups_CXXFLAGS = $(APDK_ENDIAN_FLAG) $(DBUS_CFLAGS) $(AM_CXXFLAGS)
+ hpcups_LDFLAGS = $(AM_LDFLAGS)
+-hpcups_LDADD = -L./prnt/hpcups/ -ljpeg -ldl -lImageProcessor -lcups -lcupsimage -lz $(DBUS_LIBS)
++hpcups_LDADD = -L./prnt/hpcups/ -ljpeg -ldl -lcups -lcupsimage -lz $(DBUS_LIBS)
+ #else
+ #hpcupsdir = $(cupsfilterdir)
+ #hpcups_PROGRAMS = hpcups
+@@ -707,20 +707,6 @@ endif #HPLIP_CLASS_DRIVER
+ 
+ install-data-hook:
+ if HPLIP_BUILD
+-	if [ \( "$(UNAME)" = "x86_64" -a  -d "$(libdir)/" \) ]; then \
+-		cp prnt/hpcups/libImageProcessor-x86_64.so $(libdir)/ ; \
+-		chmod 775 $(libdir)/libImageProcessor-x86_64.so ; \
+-		ln -sf $(libdir)/libImageProcessor-x86_64.so $(libdir)/libImageProcessor.so ; \
+-	fi; \
+-	if [ \( \( "$(UNAME)" = "i686" -o "$(UNAME)" = "i386" \) -a -d "$(libdir)/" \) ]; then \
+-		cp prnt/hpcups/libImageProcessor-x86_32.so $(libdir)/ ; \
+-		chmod 775 $(libdir)/libImageProcessor-x86_32.so ; \
+-		ln -sf $(libdir)/libImageProcessor-x86_32.so $(libdir)/libImageProcessor.so ; \
+-	fi
+-	if [ -d "/usr/share/ipp-usb/quirks/" ]; then \
+-		echo "ipp-usb directory exists"; \
+-		cp prnt/ipp-usb/HPLIP.conf /usr/share/ipp-usb/quirks/ ; \
+-	fi
+ if !HPLIP_CLASS_DRIVER
+ #	   If scanner build, add hpaio entry to sane dll.conf.
+ 	if [ "$(scan_build)" = "yes" ]; then \
