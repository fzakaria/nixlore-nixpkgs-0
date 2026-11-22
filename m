From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamLayeredImage: normalize symlinks to mode 0777
Date: Sun, 22 Nov 2026 13:42:01 +0000
Message-ID: <591732.patch.c4de6b192a25@nixpkgs.nixlore.dev>
In-Reply-To: <591732@nixpkgs.nixlore.dev>
References: <591732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591732/commits/c4de6b192a2593f42c7b26d84a355a4d4f6038d9
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/stream_layered_image.py | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
index 0078c1cb764e..eb1ac3181b21 100644
--- a/pkgs/build-support/docker/stream_layered_image.py
+++ b/pkgs/build-support/docker/stream_layered_image.py
@@ -67,6 +67,10 @@ def archive_paths_to(obj, paths, mtime, uid, gid, uname, gname):
         ti.gid = gid
         ti.uname = uname
         ti.gname = gname
+        # normalize symlinks to mode 0777 like Linux
+        # regardless of the system where layer was constructed
+        if ti.issym():
+            ti.mode = 0o777
         return ti
 
     def nix_root(ti):
