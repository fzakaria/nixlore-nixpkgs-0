From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pg_exporter: init at 1.4.0
Date: Tue, 04 Aug 2026 14:45:54 +0000
Message-ID: <549168.patch.034ef97c68d2@nixpkgs.nixlore.dev>
In-Reply-To: <549168@nixpkgs.nixlore.dev>
References: <549168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549168/commits/034ef97c68d2b10063c24a6703c70f6343ed8101
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5e1a052b44715b172c4fa5e438ca65eb61305ec0)
---
 pkgs/by-name/pg/pg_exporter/package.nix | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/pg/pg_exporter/package.nix

diff --git a/pkgs/by-name/pg/pg_exporter/package.nix b/pkgs/by-name/pg/pg_exporter/package.nix
new file mode 100644
index 000000000000..87ec8e64f0c4
--- /dev/null
+++ b/pkgs/by-name/pg/pg_exporter/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "pg_exporter";
+  version = "1.4.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pgsty";
+    repo = "pg_exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HDXs4yUeFmdITQATIxg6uRXHlgmA6yy1hA9Zasvk/zs=";
+  };
+
+  vendorHash = "sha256-XYgRwYKar/sqMCSnJ865FsM55mCVanbXrZ6aTf6Ksvc=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [ "-s" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Advanced PostgreSQL & Pgbouncer Metrics Exporter for Prometheus";
+    homepage = "https://pigsty.io/docs/pg_exporter";
+    changelog = "https://github.com/pgsty/pg_exporter/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "pg_exporter";
+    maintainers = [ lib.maintainers.bengsparks ];
+  };
+})
