From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sympa: Fix build with gettext 0.25 and strictDeps
Date: Wed, 04 Feb 2026 14:14:33 +0000
Message-ID: <486931.patch.1199711ddde2@nixpkgs.nixlore.dev>
In-Reply-To: <486931@nixpkgs.nixlore.dev>
References: <486931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486931/commits/1199711ddde21e3e9da29a6ffaf7d19162590a78
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d0dca3a724b42b84103be80f55fc8b35f4731cf7)
---
 pkgs/by-name/sy/sympa/gettext-0.25.patch | 21 +++++++++++++++++++++
 pkgs/by-name/sy/sympa/package.nix        | 16 +++++++++-------
 2 files changed, 30 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/sy/sympa/gettext-0.25.patch

diff --git a/pkgs/by-name/sy/sympa/gettext-0.25.patch b/pkgs/by-name/sy/sympa/gettext-0.25.patch
new file mode 100644
index 000000000000..cf1a71eec0b9
--- /dev/null
+++ b/pkgs/by-name/sy/sympa/gettext-0.25.patch
@@ -0,0 +1,21 @@
+diff --git a/configure.ac b/configure.ac
+index 2182b31..6292827 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -23,12 +23,14 @@
+ # You should have received a copy of the GNU General Public License
+ # along with this program.  If not, see <http://www.gnu.org/licenses/>.
+ 
++AC_CONFIG_MACRO_DIRS([m4])
++
+ AC_PREREQ(2.60)
+ AC_INIT(sympa, 6.2.76, devel@sympa.community)
+ AM_INIT_AUTOMAKE([foreign -Wall -Werror 1.9 tar-pax])
+ m4_ifdef([AM_SILENT_RULES], [AM_SILENT_RULES([yes])])
+-AM_PO_SUBDIRS
+-GETTEXT_MACRO_VERSION=0.19
++AM_GNU_GETTEXT([external])
++AM_GNU_GETTEXT_VERSION([0.25])
+ 
+ AC_PREFIX_DEFAULT(/home/sympa)
+ 
diff --git a/pkgs/by-name/sy/sympa/package.nix b/pkgs/by-name/sy/sympa/package.nix
index 6b69898e9c64..11ff91398510 100644
--- a/pkgs/by-name/sy/sympa/package.nix
+++ b/pkgs/by-name/sy/sympa/package.nix
@@ -93,13 +93,15 @@ stdenv.mkDerivation rec {
     "--with-spooldir=${dataDir}/spool"
     "--with-expldir=${dataDir}/list_data"
   ];
-  nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ perlEnv ];
-  patches = [ ./make-docs.patch ];
-
-  prePatch = ''
-    patchShebangs po/sympa/add-lang.pl
-  '';
+  nativeBuildInputs = [
+    autoreconfHook
+    perlEnv
+  ];
+  strictDeps = true;
+  patches = [
+    ./make-docs.patch
+    ./gettext-0.25.patch
+  ];
 
   preInstall = ''
     mkdir "$TMP/bin"
