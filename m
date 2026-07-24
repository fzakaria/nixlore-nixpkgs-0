From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/28] libuv: retain hierarchical CPU quota limits
Date: Fri, 24 Jul 2026 02:02:34 +0000
Message-ID: <545092.patch.3391816d8809@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/3391816d880995c6d6d1f08b7b7fc36d25417792
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retain the minimum quota while traversing cgroup ancestors and apply the same source repairs to Torch's vendored libuv.

Assisted-by: Codex
---
 pkgs/by-name/li/libuv/cgroup-cpu-quota.patch  | 30 +++++++++++++++++++
 pkgs/by-name/li/libuv/package.nix             |  2 ++
 .../python-modules/torch/source/src.nix       | 27 +++++++++++++----
 3 files changed, 54 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/li/libuv/cgroup-cpu-quota.patch

diff --git a/pkgs/by-name/li/libuv/cgroup-cpu-quota.patch b/pkgs/by-name/li/libuv/cgroup-cpu-quota.patch
new file mode 100644
index 000000000000..79a0c2c72e5c
--- /dev/null
+++ b/pkgs/by-name/li/libuv/cgroup-cpu-quota.patch
@@ -0,0 +1,30 @@
+From e3b09200580cc775e46fcc307a96bb7ea98410f2 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 3 Oct 2026 10:47:11 -0700
+Subject: [PATCH] linux: return the minimum hierarchical CPU quota
+
+The cgroup v2 walk records the smallest finite quota but leaves the
+output at the last finite ancestor. Publish the accumulated minimum
+after traversal so a less restrictive parent cannot discard a child
+limit. Leave the no-finite-quota result unchanged.
+---
+ src/unix/linux.c | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/src/unix/linux.c b/src/unix/linux.c
+index 1109648..88d8143 100644
+--- a/src/unix/linux.c
++++ b/src/unix/linux.c
+@@ -2368,6 +2368,9 @@ next:
+     *last_slash = '\0';
+   }
+ 
++  if (min_quota != LLONG_MAX)
++    *quota = min_quota;
++
+   return 0;
+ }
+ 
+-- 
+2.43.0
+
diff --git a/pkgs/by-name/li/libuv/package.nix b/pkgs/by-name/li/libuv/package.nix
index d8bc57b626cb..1d925974855d 100644
--- a/pkgs/by-name/li/libuv/package.nix
+++ b/pkgs/by-name/li/libuv/package.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-AC1LS6PfieP8IjGhoIwm0WcLNIsUgULyP7V4HuvSqbg=";
   };
 
+  patches = [ ./cgroup-cpu-quota.patch ];
+
   outputs = [
     "out"
     "dev"
diff --git a/pkgs/development/python-modules/torch/source/src.nix b/pkgs/development/python-modules/torch/source/src.nix
index 30ff2563abb4..80f745558c81 100644
--- a/pkgs/development/python-modules/torch/source/src.nix
+++ b/pkgs/development/python-modules/torch/source/src.nix
@@ -2,6 +2,8 @@
   version,
   fetchFromGitLab,
   fetchFromGitHub,
+  fetchpatch,
+  applyPatches,
   runCommand,
 }:
 assert version == "2.14.1";
@@ -228,11 +230,26 @@ rec {
     rev = "910b55815be16109f04f4180e9adee14fb4ce281";
     hash = "sha256-AsPZt+ylfdGpytQ1RoQljKeXE2uGkGONCaWzLK2sZhA=";
   };
-  src_libuv = fetchFromGitHub {
-    owner = "libuv";
-    repo = "libuv";
-    rev = "5152db2cbfeb5582e9c27c5ea1dba2cd9e10759b";
-    hash = "sha256-ayTk3qkeeAjrGj5ab7wF7vpWI8XWS1EeKKUqzaD/LY0=";
+  src_libuv = applyPatches {
+    src = fetchFromGitHub {
+      owner = "libuv";
+      repo = "libuv";
+      rev = "5152db2cbfeb5582e9c27c5ea1dba2cd9e10759b";
+      hash = "sha256-ayTk3qkeeAjrGj5ab7wF7vpWI8XWS1EeKKUqzaD/LY0=";
+    };
+    patches = [
+      (fetchpatch {
+        name = "libuv-cgroup-path-buffer.patch";
+        url = "https://github.com/libuv/libuv/commit/b00c5d1a09c094020044e79e19f478a25b8e1431.patch";
+        hash = "sha256-dhq7cCW937q2/zYzCArkc7KHX4lT9G5B/pc/iCcEyzA=";
+      })
+      (fetchpatch {
+        name = "libuv-fractional-cpu-quota.patch";
+        url = "https://github.com/libuv/libuv/commit/2e7c07f4d10c1b391a7138471c49f4aae3c47d8d.patch";
+        hash = "sha256-b1Hc76jKP0UPQN34GJ+7r3afy8zeEGEB8kOSi38qLf4=";
+      })
+      ../../../../by-name/li/libuv/cgroup-cpu-quota.patch
+    ];
   };
   src_mimalloc = fetchFromGitHub {
     owner = "microsoft";
