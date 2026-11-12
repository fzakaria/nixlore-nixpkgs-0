From: "Athan Clark" <athan.clark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] postgresqlPackages.pgmp: init at 1.0.6
Date: Thu, 12 Nov 2026 06:01:42 +0000
Message-ID: <587041.patch.25a7a38d7218@nixpkgs.nixlore.dev>
In-Reply-To: <587041@nixpkgs.nixlore.dev>
References: <587041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587041/commits/25a7a38d721860d10ccd5555531af7c4588b2bc8
X-GitHub-Login: athanclark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/servers/sql/postgresql/ext/pgmp.nix | 39 ++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pgmp.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pgmp.nix b/pkgs/servers/sql/postgresql/ext/pgmp.nix
new file mode 100644
index 000000000000..8f6763ce3605
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pgmp.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  gmp,
+  postgresql,
+  postgresqlBuildExtension,
+  python3,
+}:
+
+postgresqlBuildExtension (finalAttrs: {
+  pname = "pgmp";
+  version = "1.0.6";
+
+  src = fetchFromGitHub {
+    owner = "dvarrazzo";
+    repo = "pgmp";
+    tag = "rel-${finalAttrs.version}";
+    hash = "sha256-D0zdDXFf8XJkRKOvxGuhy/sWAWoEquRmYv1wnD3Vz+I=";
+  };
+
+  nativeBuildInputs = [ python3 ];
+  buildInputs = [ gmp ];
+
+  # The extension's install scripts are generated from its sources.
+  preBuild = ''
+    python3 tools/unmix.py < sql/pgmp.pysql > sql/pgmp--1.1.sql
+    python3 tools/sql2extension.py --extname pgmp sql/pgmp--1.1.sql > sql/pgmp--unpackaged--1.1.sql
+  '';
+  makeFlags = [ "with_llvm=no" ];
+
+  meta = {
+    description = "Arbitrary precision integers and rationals for PostgreSQL";
+    homepage = "https://github.com/dvarrazzo/pgmp";
+    changelog = "https://github.com/dvarrazzo/pgmp/blob/rel-${finalAttrs.version}/docs/news.rst";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ athanclark ];
+    platforms = postgresql.meta.platforms;
+  };
+})
