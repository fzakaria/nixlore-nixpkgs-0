From: "nully0x" <olusegunsamson@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgbot: init at 0.4.3
Date: Sat, 03 Oct 2026 06:33:48 +0000
Message-ID: <569683.patch.ba6605b0639a@nixpkgs.nixlore.dev>
In-Reply-To: <569683@nixpkgs.nixlore.dev>
References: <569683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569683/commits/ba6605b0639ae4fcdcdf54864e4d20391333a9ec
X-GitHub-Login: nully0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgbot/package.nix | 45 +++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/pg/pgbot/package.nix

diff --git a/pkgs/by-name/pg/pgbot/package.nix b/pkgs/by-name/pg/pgbot/package.nix
new file mode 100644
index 000000000000..f944338753fe
--- /dev/null
+++ b/pkgs/by-name/pg/pgbot/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "pgbot";
+  version = "0.4.3";
+
+  src = fetchFromGitHub {
+    owner = "pgrundev";
+    repo = "pgbot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-khQVFOGqsIaVUDBlDOdA48xdqmxF4YhwYGXYnAiaJ/o=";
+  };
+
+  vendorHash = "sha256-A6BqprG7/Fi1Yi7jrVIlpxfyvfKmAyzUR2JEr+yoFTA=";
+
+  subPackages = [ "cmd/pgbot" ];
+
+  __structuredAttrs = true;
+
+  env.CGO_ENABLED = "0";
+
+  ldflags = [
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "In-database observability for PostgreSQL";
+    longDescription = ''
+      pgbot is a read-only PostgreSQL observability CLI. A single static
+      binary connects with a read-only role, reads Postgres's own
+      statistics views, and prints findings-first health reports plus
+      diffs against previous runs. No agent, no external service, no
+      write privilege anywhere in the path.
+    '';
+    homepage = "https://github.com/pgrundev/pgbot";
+    changelog = "https://github.com/pgrundev/pgbot/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "pgbot";
+  };
+})
