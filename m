From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unqlite: rec -> finalAttrs, move to by-name
Date: Wed, 02 Sep 2026 03:59:04 +0000
Message-ID: <558991.patch.3d0d76207d79@nixpkgs.nixlore.dev>
In-Reply-To: <558991@nixpkgs.nixlore.dev>
References: <558991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558991/commits/3d0d76207d79575f5cd2cc5f41cef6ed9dce519b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unqlite/package.nix           | 43 +++++++++++++++++++
 .../development/libraries/unqlite/default.nix | 42 ------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 43 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/un/unqlite/package.nix
 delete mode 100644 pkgs/development/libraries/unqlite/default.nix

diff --git a/pkgs/by-name/un/unqlite/package.nix b/pkgs/by-name/un/unqlite/package.nix
new file mode 100644
index 000000000000..de260d78c20d
--- /dev/null
+++ b/pkgs/by-name/un/unqlite/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "unqlite";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "symisc";
+    repo = "unqlite";
+    tag = finalAttrs.version;
+    hash = "sha256-HXhI+IEnBBsWzI+EriGqqkJmeyOF+Y/NJzu4rMd0eY0=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    homepage = "https://unqlite.org/";
+    description = "Self-contained, serverless, zero-conf, transactional NoSQL DB library";
+    longDescription = ''
+      UnQLite is a in-process software library which implements a
+      self-contained, serverless, zero-configuration, transactional NoSQL
+      database engine. UnQLite is a document store database similar to MongoDB,
+      Redis, CouchDB etc. as well a standard Key/Value store similar to
+      BerkeleyDB, LevelDB, etc.
+
+      UnQLite is an embedded NoSQL (Key/Value store and Document-store) database
+      engine. Unlike most other NoSQL databases, UnQLite does not have a
+      separate server process. UnQLite reads and writes directly to ordinary
+      disk files. A complete database with multiple collections, is contained in
+      a single disk file. The database file format is cross-platform, you can
+      freely copy a database between 32-bit and 64-bit systems or between
+      big-endian and little-endian architectures.
+    '';
+    maintainers = [ ];
+    license = lib.licenses.bsd2;
+    priority = 10;
+  };
+})
diff --git a/pkgs/development/libraries/unqlite/default.nix b/pkgs/development/libraries/unqlite/default.nix
deleted file mode 100644
index 8b368b6e6c8f..000000000000
--- a/pkgs/development/libraries/unqlite/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "unqlite";
-  version = "1.2.1";
-
-  src = fetchFromGitHub {
-    owner = "symisc";
-    repo = "unqlite";
-    tag = version;
-    hash = "sha256-HXhI+IEnBBsWzI+EriGqqkJmeyOF+Y/NJzu4rMd0eY0=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  meta = {
-    homepage = "https://unqlite.org/";
-    description = "Self-contained, serverless, zero-conf, transactional NoSQL DB library";
-    longDescription = ''
-      UnQLite is a in-process software library which implements a
-      self-contained, serverless, zero-configuration, transactional NoSQL
-      database engine. UnQLite is a document store database similar to MongoDB,
-      Redis, CouchDB etc. as well a standard Key/Value store similar to
-      BerkeleyDB, LevelDB, etc.
-
-      UnQLite is an embedded NoSQL (Key/Value store and Document-store) database
-      engine. Unlike most other NoSQL databases, UnQLite does not have a
-      separate server process. UnQLite reads and writes directly to ordinary
-      disk files. A complete database with multiple collections, is contained in
-      a single disk file. The database file format is cross-platform, you can
-      freely copy a database between 32-bit and 64-bit systems or between
-      big-endian and little-endian architectures.
-    '';
-    maintainers = [ ];
-    license = lib.licenses.bsd2;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b3c7c74cdff..e23ecf3ddd68 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6646,8 +6646,6 @@ with pkgs;
 
   sqlite = lowPrio (callPackage ../development/libraries/sqlite { });
 
-  unqlite = lowPrio (callPackage ../development/libraries/unqlite { });
-
   inherit
     (callPackage ../development/libraries/sqlite/tools.nix {
     })
