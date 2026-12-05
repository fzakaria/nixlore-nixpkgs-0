From: "neilotoole" <neilotoole@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sq: enable SQLite build tags and only build the sq binary
Date: Sat, 05 Dec 2026 05:59:19 +0000
Message-ID: <597814.patch.0ed86323563c@nixpkgs.nixlore.dev>
In-Reply-To: <597814@nixpkgs.nixlore.dev>
References: <597814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597814/commits/0ed86323563c9dbdaecd5209b48056e2a93f34ad
X-GitHub-Login: neilotoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sq's SQLite driver is go-sqlite3, a cgo package that compiles the
SQLite C source into the binary. Optional SQLite features are selected
with Go build tags, which set SQLite compile-time options; for example,
sqlite_fts5 adds -DSQLITE_ENABLE_FTS5. Without any tags, SQLite is
built with its default options, so FTS5 tables cannot be created or
read, and the SQL math functions are missing:

  no such module: fts5
  no such function: sqrt

These are the tags upstream uses for its release builds, and lists in
its install docs for go install. They only change compile options for
the bundled SQLite, and add no dependencies. sqlite_icu is left out, as
in the release builds, since it would add an ICU dependency.

Also set subPackages, so that only sq is built. Without it,
buildGoModule builds every main package in the module, and bin/ also
holds three internal dev tools from the sq repo (fixgoto, genxlsx and
portsakila) that should not end up on users' PATH.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sq/sq/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/sq/sq/package.nix b/pkgs/by-name/sq/sq/package.nix
index 4924bbd66ba2..05e2881cc3a0 100644
--- a/pkgs/by-name/sq/sq/package.nix
+++ b/pkgs/by-name/sq/sq/package.nix
@@ -25,11 +25,22 @@ buildGoModule (finalAttrs: {
 
   proxyVendor = true;
 
+  subPackages = [ "." ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   # Some tests violates sandbox constraints.
   doCheck = false;
 
+  tags = [
+    "sqlite_vtable"
+    "sqlite_stat4"
+    "sqlite_fts5"
+    "sqlite_introspect"
+    "sqlite_json"
+    "sqlite_math_functions"
+  ];
+
   ldflags = [
     "-s"
     "-X=github.com/neilotoole/sq/cli/buildinfo.Version=v${finalAttrs.version}"
