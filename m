From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgread: init at 0-unstable-2026-01-18
Date: Wed, 04 Feb 2026 08:17:42 +0000
Message-ID: <486853.patch.3f8a54eece12@nixpkgs.nixlore.dev>
In-Reply-To: <486853@nixpkgs.nixlore.dev>
References: <486853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486853/commits/3f8a54eece1283bd4535a55491340e780380834d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tools to read PostgreSQL data files without credentials

https://github.com/Chocapikk/pgread
---
 pkgs/by-name/pg/pgread/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/pg/pgread/package.nix

diff --git a/pkgs/by-name/pg/pgread/package.nix b/pkgs/by-name/pg/pgread/package.nix
new file mode 100644
index 000000000000..92518d70f79d
--- /dev/null
+++ b/pkgs/by-name/pg/pgread/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "pgread";
+  version = "0-unstable-2026-01-18";
+
+  src = fetchFromGitHub {
+    owner = "Chocapikk";
+    repo = "pgread";
+    rev = "48a71943fd1fed407a2bf6c9e0afaefabb7e26fc";
+    hash = "sha256-Z9fXFygc7ftP3+6K8JMmaVjoMw1+dgHRvzM2TUhySwM=";
+  };
+
+  vendorHash = "sha256-rF9neBKy8HZQBKAaNiA0uAmVLtX93oblkZTowbfnUzs=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/Chocapikk/pgread/pgdump.Version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Tools to read PostgreSQL data files without credentials";
+    homepage = "https://github.com/Chocapikk/pgread";
+    license = lib.licenses.wtfpl;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pgread";
+  };
+})
