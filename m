From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.ogr_fdw: init at 1.1.9
Date: Tue, 29 Sep 2026 07:07:04 +0000
Message-ID: <568163.patch.e6dde4a5381c@nixpkgs.nixlore.dev>
In-Reply-To: <568163@nixpkgs.nixlore.dev>
References: <568163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568163/commits/e6dde4a5381cda0419760433114a4b8836ac9361
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ext/ogr_fdw/fix_makefile_install.patch    | 25 +++++++++++++
 .../sql/postgresql/ext/ogr_fdw/package.nix    | 35 +++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/ogr_fdw/fix_makefile_install.patch
 create mode 100644 pkgs/servers/sql/postgresql/ext/ogr_fdw/package.nix

diff --git a/pkgs/servers/sql/postgresql/ext/ogr_fdw/fix_makefile_install.patch b/pkgs/servers/sql/postgresql/ext/ogr_fdw/fix_makefile_install.patch
new file mode 100644
index 000000000000..b222d3c7ba03
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ogr_fdw/fix_makefile_install.patch
@@ -0,0 +1,25 @@
+From cbe17df3c3cd0f22bb9754f63f501b0fb7db30ab Mon Sep 17 00:00:00 2001
+From: Augustin Trancart <augustin.trancart@oslandia.com>
+Date: Fri, 9 Oct 2026 16:06:48 +0200
+Subject: [PATCH] Fix install directory for ogr_fdw_info
+
+---
+ Makefile | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/Makefile b/Makefile
+index 51ab3e100ebe0998470519ec311ac5af7dacf563..30208914427ea95f4ad81a728108f0237f398ccd 100644
+--- a/Makefile
++++ b/Makefile
+@@ -83,7 +83,10 @@ ogr_fdw_info$(X): ogr_fdw_info.o ogr_fdw_common.o stringbuffer.o
+ clean-exe:
+ 	rm -f ogr_fdw_info$(X) ogr_fdw_info.o stringbuffer.o
+ 
+-install-exe: all
++$(DESTDIR)$(bindir):
++	mkdir -p $(DESTDIR)$(bindir)
++
++install-exe: all $(DESTDIR)$(bindir)
+ 	$(INSTALL_PROGRAM) ogr_fdw_info$(X) '$(DESTDIR)$(bindir)'
+ 
+ all: ogr_fdw_info$(X)
diff --git a/pkgs/servers/sql/postgresql/ext/ogr_fdw/package.nix b/pkgs/servers/sql/postgresql/ext/ogr_fdw/package.nix
new file mode 100644
index 000000000000..153f45d47786
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ogr_fdw/package.nix
@@ -0,0 +1,35 @@
+{
+  fetchFromGitHub,
+  fetchpatch2,
+  gdal,
+  lib,
+  postgresql,
+  postgresqlBuildExtension,
+}:
+
+postgresqlBuildExtension (finalAttrs: {
+  pname = "ogr_fdw";
+  version = "1.1.9";
+
+  src = fetchFromGitHub {
+    owner = "pramsey";
+    repo = "pgsql-ogr-fdw";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-S9WowU0kZZD15cqLQXo6j4M+HP8ESvH7Drp3SW5HqTU=";
+  };
+
+  # see https://github.com/pramsey/pgsql-ogr-fdw/pull/280
+  patches = [ ./fix_makefile_install.patch ];
+
+  # for gdal-config
+  nativeBuildInputs = [ gdal ];
+
+  meta = {
+    description = "PostgreSQL foreign data wrapper for OGR";
+    homepage = "https://github.com/pramsey/pgsql-ogr-fdw";
+    changelog = "https://github.com/pramsey/pgsql-ogr-fdw/releases/tag/v${finalAttrs.version}";
+    teams = [ lib.teams.geospatial ];
+    platforms = postgresql.meta.platforms;
+    license = lib.licenses.mit;
+  };
+})
