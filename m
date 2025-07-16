From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firewalld: fix build with gettext 0.25
Date: Wed, 16 Jul 2025 03:02:33 +0000
Message-ID: <425661.patch.4820b19fc41e@nixpkgs.nixlore.dev>
In-Reply-To: <425661@nixpkgs.nixlore.dev>
References: <425661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425661/commits/4820b19fc41e58e495600f72497b91c00805f10b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fa36e9a879a88ce73eafe89d692cb85f8c40f403)
---
 pkgs/by-name/fi/firewalld/gettext-0.25.patch | 14 ++++++++++++++
 pkgs/by-name/fi/firewalld/package.nix        |  2 ++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/fi/firewalld/gettext-0.25.patch

diff --git a/pkgs/by-name/fi/firewalld/gettext-0.25.patch b/pkgs/by-name/fi/firewalld/gettext-0.25.patch
new file mode 100644
index 000000000000..0205e1914d52
--- /dev/null
+++ b/pkgs/by-name/fi/firewalld/gettext-0.25.patch
@@ -0,0 +1,14 @@
+--- a/configure.ac
++++ b/configure.ac
+@@ -152,8 +152,10 @@
+ AC_SUBST([GETTEXT_PACKAGE], '[PKG_NAME]')
+ AC_DEFINE_UNQUOTED([GETTEXT_PACKAGE], ["$GETTEXT_PACKAGE"],)
+ 
++AM_GNU_GETTEXT_VERSION([0.22.5])
++AM_GNU_GETTEXT([external])
++
+ IT_PROG_INTLTOOL([0.35.0], [no-xml])
+-AM_PO_SUBDIRS
+ 
+ AC_CONFIG_COMMANDS([xsl-cleanup],,[rm -f doc/xml/transform-*.xsl])
+ 
diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
index 7772c2c0fa71..8e92a057edbc 100644
--- a/pkgs/by-name/fi/firewalld/package.nix
+++ b/pkgs/by-name/fi/firewalld/package.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation rec {
     ./add-config-path-env-var.patch
     ./respect-xml-catalog-files-var.patch
     ./specify-localedir.patch
+
+    ./gettext-0.25.patch
   ];
 
   postPatch =
