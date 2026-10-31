From: "Patrick Chilton" <chpatrick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: fix build with libuv 1.53
Date: Sat, 31 Oct 2026 13:38:06 +0000
Message-ID: <581407.patch.5de7b8d5da19@nixpkgs.nixlore.dev>
In-Reply-To: <581407@nixpkgs.nixlore.dev>
References: <581407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581407/commits/5de7b8d5da1905af77620777098d8a76fb3fba88
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled qatlib and qatzip are configured by running their
autogen.sh, which have their shebang below the license header. libuv
1.53 spawns processes with posix_spawn, which unlike execvp doesn't fall
back to /bin/sh for such scripts, so CMake now fails to run them with
"exec format error".

Add a shebang on the first line, and fail once a ceph update fixes this.

Fixes #576414
---
 pkgs/by-name/ce/ceph/ceph.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
index 7f0a51e8195e..6135b9841183 100644
--- a/pkgs/by-name/ce/ceph/ceph.nix
+++ b/pkgs/by-name/ce/ceph/ceph.nix
@@ -275,6 +275,20 @@ stdenv.mkDerivation {
 
     # The install target needs to be in PYTHONPATH for "*.pth support" check to succeed
     export PYTHONPATH=$PYTHONPATH:$lib/$sitePackages:$out/$sitePackages
+
+    # qatlib's and qatzip's autogen.sh have their shebang below the license
+    # header. CMake (via libuv >= 1.53) spawns them with posix_spawn, which
+    # unlike execvp doesn't fall back to /bin/sh, so they fail with
+    # "exec format error". Fixed by newer qatlib and qatzip, which ceph is
+    # updating to in https://github.com/ceph/ceph/pull/73061.
+    # See: https://github.com/NixOS/nixpkgs/issues/576414
+    for f in src/{qatlib,qatzip}/autogen.sh; do
+      if head -n1 "$f" | grep -q '^#!'; then
+        echo "$f already starts with a shebang, remove this workaround"
+        exit 1
+      fi
+      sed -i '1i #!/bin/sh' "$f"
+    done
     patchShebangs src/
   '';
 
