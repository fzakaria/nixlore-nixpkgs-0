From: "eduardofuncao" <me@eduardofuncao.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squix: init at 0.4.0-beta
Date: Thu, 16 Apr 2026 15:06:36 +0000
Message-ID: <510617.patch.24542980a324@nixpkgs.nixlore.dev>
In-Reply-To: <510617@nixpkgs.nixlore.dev>
References: <510617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510617/commits/24542980a3240792ed4633a0398b6e1b08c8d546
X-GitHub-Login: eduardofuncao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal CLI tool for managing SQL queries across multiple databases
(PostgreSQL, MySQL, SQLite, Oracle, SQL Server, ClickHouse, Firebird, DuckDB).

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 maintainers/maintainer-list.nix  |  6 ++++++
 pkgs/by-name/s/squix/package.nix | 33 ++++++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/s/squix/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c841ad38cbc9..6e4d4324bad7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7646,6 +7646,12 @@
     githubId = 1181393;
     name = "Eduard Bachmakov";
   };
+  eduardofuncao = {
+    email = "eduardofuncao@hotmail.com";
+    github = "eduardofuncao";
+    githubId = 45571086;
+    name = "Eduardo Função";
+  };
   edude03 = {
     email = "michael@melenion.com";
     github = "edude03";
diff --git a/pkgs/by-name/s/squix/package.nix b/pkgs/by-name/s/squix/package.nix
new file mode 100644
index 000000000000..96b2a65c09ba
--- /dev/null
+++ b/pkgs/by-name/s/squix/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "squix";
+  version = "0.4.0-beta";
+
+  src = fetchFromGitHub {
+    owner = "eduardofuncao";
+    repo = "squix";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-lJOXzBgVgRdUi+btu/eOlYXDLhS2FLEnJQ/UjGk5jF4=";
+  };
+
+  vendorHash = "sha256-JRmNajvCb57dMo8eggOD1m4N01p2RSK8r49pmBB56Z0=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Minimal CLI tool for managing SQL queries across multiple databases";
+    homepage = "https://github.com/eduardofuncao/squix";
+    license = lib.licenses.mit;
+    mainProgram = "squix";
+    maintainers = with lib.maintainers; [ eduardofuncao ];
+  };
+})
