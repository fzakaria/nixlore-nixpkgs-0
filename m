From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.ogr_fdw: init at 1.1.9
Date: Tue, 29 Sep 2026 07:05:39 +0000
Message-ID: <568162.patch.60ae4e066342@nixpkgs.nixlore.dev>
In-Reply-To: <568162@nixpkgs.nixlore.dev>
References: <568162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568162/commits/60ae4e06634257566d06e7e3415ab8aaa17a7ec5
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/ogr_fdw.nix | 38 +++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/ogr_fdw.nix

diff --git a/pkgs/servers/sql/postgresql/ext/ogr_fdw.nix b/pkgs/servers/sql/postgresql/ext/ogr_fdw.nix
new file mode 100644
index 000000000000..6a0b76494162
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ogr_fdw.nix
@@ -0,0 +1,38 @@
+{
+  fetchFromGitHub,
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
+  # for gdal-config
+  nativeBuildInputs = [ gdal ];
+
+  postInstall = ''
+    # upstream install target seems to be broken
+    mv -v $out/bin $out/ogr_fdw_info
+    mkdir -v $out/bin
+    mv -v $out/ogr_fdw_info $out/bin
+  '';
+
+  src = fetchFromGitHub {
+    owner = "pramsey";
+    repo = "pgsql-ogr-fdw";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-S9WowU0kZZD15cqLQXo6j4M+HP8ESvH7Drp3SW5HqTU=";
+  };
+
+  meta = {
+    description = "PostgreSQL foreign data wrapper for OGR";
+    homepage = "https://github.com/pramsey/pgsql-ogr-fdw";
+    changelog = "https://github.com/pramsey/pgsql-ogr-fdw/releases/tag/v${finalAttrs.version}";
+    teams = lib.teams.geospatial;
+    platforms = postgresql.meta.platforms;
+    license = lib.licenses.mit;
+  };
+})
