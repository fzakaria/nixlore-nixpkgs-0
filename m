From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] slurm-spank-x11: add backward compatibility patch
Date: Thu, 04 Jun 2026 12:44:23 +0000
Message-ID: <527960.patch.99602dbb5e27@nixpkgs.nixlore.dev>
In-Reply-To: <527960@nixpkgs.nixlore.dev>
References: <527960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527960/commits/99602dbb5e2709fea4d2aaea516f9e9b92412c2a
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sl/slurm-spank-x11/backward-compat.patch      | 15 +++++++++++++++
 pkgs/by-name/sl/slurm-spank-x11/package.nix       |  5 ++++-
 2 files changed, 19 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/sl/slurm-spank-x11/backward-compat.patch

diff --git a/pkgs/by-name/sl/slurm-spank-x11/backward-compat.patch b/pkgs/by-name/sl/slurm-spank-x11/backward-compat.patch
new file mode 100644
index 000000000000..2787692b63cc
--- /dev/null
+++ b/pkgs/by-name/sl/slurm-spank-x11/backward-compat.patch
@@ -0,0 +1,15 @@
+diff --git a/slurm-spank-x11-plug.c b/slurm-spank-x11-plug.c
+index bef6c14..feaf041 100644
+--- a/slurm-spank-x11-plug.c
++++ b/slurm-spank-x11-plug.c
+@@ -36,6 +36,10 @@
+ 
+ #include <stdint.h>
+ 
++#ifndef SLURM_BACKWARD_COMPAT
++#define SLURM_BACKWARD_COMPAT 1
++#endif
++
+ #include <slurm/slurm.h>
+ #include <slurm/spank.h>
+ 
diff --git a/pkgs/by-name/sl/slurm-spank-x11/package.nix b/pkgs/by-name/sl/slurm-spank-x11/package.nix
index 381b9aaf88c2..5a5d694c9b3e 100644
--- a/pkgs/by-name/sl/slurm-spank-x11/package.nix
+++ b/pkgs/by-name/sl/slurm-spank-x11/package.nix
@@ -15,7 +15,10 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1dmsr7whxcxwnlvl1x4s3bqr5cr6q5ssb28vqi67w5hj4sshisry";
   };
 
-  patches = [ ./hostlist.patch ];
+  patches = [
+    ./hostlist.patch
+    ./backward-compat.patch
+  ];
 
   # Required for build with gcc-14
   env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
