From: "Samuel Cobb" <sjcobb2003@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresqlPackages.pgactive: init at 2.1.8
Date: Tue, 11 Aug 2026 06:48:11 +0000
Message-ID: <551368.patch.e67448e7d43d@nixpkgs.nixlore.dev>
In-Reply-To: <551368@nixpkgs.nixlore.dev>
References: <551368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551368/commits/e67448e7d43d83dbabab1ee53277c7bd15788a32
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgactive.nix | 55 ++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pgactive.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pgactive.nix b/pkgs/servers/sql/postgresql/ext/pgactive.nix
new file mode 100644
index 000000000000..46ce3c1d0cc2
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pgactive.nix
@@ -0,0 +1,55 @@
+{
+  fetchFromGitHub,
+  lib,
+  postgresql,
+  postgresqlBuildExtension,
+  postgresqlTestExtension,
+  pkg-config,
+}:
+postgresqlBuildExtension (finalAttrs: {
+  pname = "pgactive";
+  version = "2.1.8";
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "pgactive";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XkGKhNF9ohfWluKYNGvTRSLgoOp6jYzyaL10BIj0igo=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  postPatch = ''
+    touch .distgitrev
+  '';
+
+  buildInputs = postgresql.buildInputs;
+
+  passthru.tests = {
+    extension = postgresqlTestExtension {
+      inherit (finalAttrs) finalPackage;
+
+      # Needed for pgactive to boot successfully.
+      postgresqlExtraSettings = ''
+        shared_preload_libraries = 'pgactive'
+        track_commit_timestamp = 'on'
+        wal_level = 'logical'
+      '';
+
+      sql = ''
+        CREATE EXTENSION pgactive;
+      '';
+    };
+  };
+
+  meta = {
+    description = "Active-active Replication Extension for PostgreSQL";
+    homepage = "https://github.com/aws/pgactive";
+    changelog = "https://github.com/aws/pgactive/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ sjcobb ];
+    platforms = postgresql.meta.platforms;
+    license = lib.licenses.asl20;
+  };
+})
