From: "Achraf Elghinoussi" <achraf@lubab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] rocksdb_11_8: move to by-name rocksdb_8_3: move to by-name rocksdb_9_10: move to by-name
Date: Mon, 19 Oct 2026 15:17:14 +0000
Message-ID: <576026.patch.afad795f0799@nixpkgs.nixlore.dev>
In-Reply-To: <576026@nixpkgs.nixlore.dev>
References: <576026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576026/commits/afad795f0799832f3eb62bb3255f29300d96d677
X-GitHub-Login: TheLubab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rocksdb/default.nix      | 14 --------------
 pkgs/by-name/ro/rocksdb/package.nix      |  6 ++----
 pkgs/by-name/ro/rocksdb_11_8/package.nix |  6 ++++++
 pkgs/by-name/ro/rocksdb_8_3/package.nix  |  6 ++++++
 pkgs/by-name/ro/rocksdb_9_10/package.nix |  6 ++++++
 pkgs/top-level/all-packages.nix          |  6 ------
 6 files changed, 20 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/by-name/ro/rocksdb/default.nix
 create mode 100644 pkgs/by-name/ro/rocksdb_11_8/package.nix
 create mode 100644 pkgs/by-name/ro/rocksdb_8_3/package.nix
 create mode 100644 pkgs/by-name/ro/rocksdb_9_10/package.nix

diff --git a/pkgs/by-name/ro/rocksdb/default.nix b/pkgs/by-name/ro/rocksdb/default.nix
deleted file mode 100644
index 305444dd3a63..000000000000
--- a/pkgs/by-name/ro/rocksdb/default.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-pkgs: {
-  rocksdb_11_8 = pkgs.callPackage ./package.nix {
-    version = "11.8.1";
-    hash = "sha256-zjOo0H8/qA879Lcw5wHp2BZzOhl+/wYluxKD9RCfQ+0=";
-  };
-  rocksdb_9_10 = pkgs.callPackage ./package.nix {
-    version = "9.10.0";
-    hash = "sha256-G+DlQwEUyd7JOCjS1Hg1cKWmA/qAiK8UpUIKcP+riGQ=";
-  };
-  rocksdb_8_3 = pkgs.callPackage ./package.nix {
-    version = "8.3.2";
-    hash = "sha256-mfIRQ8nkUbZ3Bugy3NAvOhcfzFY84J2kBUIUBcQ2/Qg=";
-  };
-}
diff --git a/pkgs/by-name/ro/rocksdb/package.nix b/pkgs/by-name/ro/rocksdb/package.nix
index e6633ef7505b..2e327e697401 100644
--- a/pkgs/by-name/ro/rocksdb/package.nix
+++ b/pkgs/by-name/ro/rocksdb/package.nix
@@ -16,19 +16,17 @@
   liburing,
   enableShared ? !stdenv.hostPlatform.isStatic,
   sse42Support ? stdenv.hostPlatform.sse4_2Support,
-  version ? "10.10.1",
-  hash ? "sha256-gszW+YY8ZZ7cRVCIXuahGopqqswNRnagZLUYYmRxzGY=",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocksdb";
-  inherit version;
+  version = "10.10.1";
 
   src = fetchFromGitHub {
     owner = "meta";
     repo = "rocksdb";
     tag = "v${finalAttrs.version}";
-    inherit hash;
+    hash = "sha256-gszW+YY8ZZ7cRVCIXuahGopqqswNRnagZLUYYmRxzGY=";
   };
 
   strictDeps = true;
diff --git a/pkgs/by-name/ro/rocksdb_11_8/package.nix b/pkgs/by-name/ro/rocksdb_11_8/package.nix
new file mode 100644
index 000000000000..0072f3172e0c
--- /dev/null
+++ b/pkgs/by-name/ro/rocksdb_11_8/package.nix
@@ -0,0 +1,6 @@
+{ rocksdb }:
+
+rocksdb.override {
+  version = "11.8.1";
+  hash = "sha256-zjOo0H8/qA879Lcw5wHp2BZzOhl+/wYluxKD9RCfQ+0=";
+}
diff --git a/pkgs/by-name/ro/rocksdb_8_3/package.nix b/pkgs/by-name/ro/rocksdb_8_3/package.nix
new file mode 100644
index 000000000000..52c52f3fffc3
--- /dev/null
+++ b/pkgs/by-name/ro/rocksdb_8_3/package.nix
@@ -0,0 +1,6 @@
+{ rocksdb }:
+
+rocksdb.override {
+  version = "8.3.2";
+  hash = "sha256-mfIRQ8nkUbZ3Bugy3NAvOhcfzFY84J2kBUIUBcQ2/Qg=";
+}
diff --git a/pkgs/by-name/ro/rocksdb_9_10/package.nix b/pkgs/by-name/ro/rocksdb_9_10/package.nix
new file mode 100644
index 000000000000..e9283db146e2
--- /dev/null
+++ b/pkgs/by-name/ro/rocksdb_9_10/package.nix
@@ -0,0 +1,6 @@
+{ rocksdb }:
+
+rocksdb.override {
+  version = "9.10.0";
+  hash = "sha256-G+DlQwEUyd7JOCjS1Hg1cKWmA/qAiK8UpUIKcP+riGQ=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02db246b5f99..7da7d07ec2bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6269,12 +6269,6 @@ with pkgs;
 
   reposilitePlugins = recurseIntoAttrs (callPackage ../by-name/re/reposilite/plugins.nix { });
 
-  inherit (import ../by-name/ro/rocksdb pkgs)
-    rocksdb_11_8
-    rocksdb_9_10
-    rocksdb_8_3
-    ;
-
   SDL = sdl12-compat;
   SDL2 = sdl2-compat;
 
