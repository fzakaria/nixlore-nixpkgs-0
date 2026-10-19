From: "Achraf Elghinoussi" <achraf@lubab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] rocksdb_9_10: moved to by-name rocksdb_8_3: moved to by-name
Date: Mon, 19 Oct 2026 15:17:12 +0000
Message-ID: <576026.patch.3d608dad786c@nixpkgs.nixlore.dev>
In-Reply-To: <576026@nixpkgs.nixlore.dev>
References: <576026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576026/commits/3d608dad786c9e47c8a1544704597c484716e029
X-GitHub-Login: TheLubab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the recommendation for multiple versions: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#recommendation-for-new-packages-with-multiple-versions
---
 pkgs/by-name/ro/rocksdb/default.nix | 10 ++++++++++
 pkgs/by-name/ro/rocksdb/package.nix |  6 ++++--
 pkgs/top-level/all-packages.nix     | 25 ++++---------------------
 3 files changed, 18 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/by-name/ro/rocksdb/default.nix

diff --git a/pkgs/by-name/ro/rocksdb/default.nix b/pkgs/by-name/ro/rocksdb/default.nix
new file mode 100644
index 000000000000..98c814947936
--- /dev/null
+++ b/pkgs/by-name/ro/rocksdb/default.nix
@@ -0,0 +1,10 @@
+pkgs: {
+  rocksdb_9_10 = pkgs.callPackage ./package.nix {
+    version = "9.10.0";
+    hash = "sha256-G+DlQwEUyd7JOCjS1Hg1cKWmA/qAiK8UpUIKcP+riGQ=";
+  };
+  rocksdb_8_3 = pkgs.callPackage ./package.nix {
+    version = "8.3.2";
+    hash = "sha256-mfIRQ8nkUbZ3Bugy3NAvOhcfzFY84J2kBUIUBcQ2/Qg=";
+  };
+}
diff --git a/pkgs/by-name/ro/rocksdb/package.nix b/pkgs/by-name/ro/rocksdb/package.nix
index 8bce61beac51..47bd95b16c3f 100644
--- a/pkgs/by-name/ro/rocksdb/package.nix
+++ b/pkgs/by-name/ro/rocksdb/package.nix
@@ -16,17 +16,19 @@
   liburing,
   enableShared ? !stdenv.hostPlatform.isStatic,
   sse42Support ? stdenv.hostPlatform.sse4_2Support,
+  version ? "10.10.1",
+  hash ? "sha256-gszW+YY8ZZ7cRVCIXuahGopqqswNRnagZLUYYmRxzGY=",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocksdb";
-  version = "10.10.1";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "meta";
     repo = "rocksdb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gszW+YY8ZZ7cRVCIXuahGopqqswNRnagZLUYYmRxzGY=";
+    inherit hash;
   };
 
   patches = lib.optional (
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b426a708c7f..999ec5bdb370 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6269,27 +6269,10 @@ with pkgs;
 
   reposilitePlugins = recurseIntoAttrs (callPackage ../by-name/re/reposilite/plugins.nix { });
 
-  rocksdb_9_10 = rocksdb.overrideAttrs rec {
-    pname = "rocksdb";
-    version = "9.10.0";
-    src = fetchFromGitHub {
-      owner = "meta";
-      repo = pname;
-      rev = "v${version}";
-      hash = "sha256-G+DlQwEUyd7JOCjS1Hg1cKWmA/qAiK8UpUIKcP+riGQ=";
-    };
-  };
-
-  rocksdb_8_3 = rocksdb.overrideAttrs rec {
-    pname = "rocksdb";
-    version = "8.3.2";
-    src = fetchFromGitHub {
-      owner = "meta";
-      repo = pname;
-      rev = "v${version}";
-      hash = "sha256-mfIRQ8nkUbZ3Bugy3NAvOhcfzFY84J2kBUIUBcQ2/Qg=";
-    };
-  };
+  inherit (import ../by-name/ro/rocksdb pkgs)
+    rocksdb_9_10
+    rocksdb_8_3
+    ;
 
   SDL = sdl12-compat;
   SDL2 = sdl2-compat;
