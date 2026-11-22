From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] streamLayeredImage: fix customisation layer determinism
Date: Sun, 22 Nov 2026 14:22:59 +0000
Message-ID: <591746.patch.748f1bae3697@nixpkgs.nixlore.dev>
In-Reply-To: <591746@nixpkgs.nixlore.dev>
References: <591746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591746/commits/748f1bae3697b0ed38c4f08ce1c43fae9f63342a
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on the system which builds the customisation layer the path
can differ, even though contents are the same.
---
 pkgs/build-support/docker/stream_layered_image.py | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
index 0078c1cb764e..c042fd840079 100644
--- a/pkgs/build-support/docker/stream_layered_image.py
+++ b/pkgs/build-support/docker/stream_layered_image.py
@@ -285,9 +285,8 @@ def add_customisation_layer(target_tar, customisation_layer, mtime):
     with open(layer_path, "rb") as f:
         target_tar.addfile(tarinfo, f)
 
-    return LayerInfo(
-        size=None, checksum=checksum, path=path, paths=[customisation_layer]
-    )
+    # Store path depends on the build system, contents not so much
+    return LayerInfo(size=None, checksum=checksum, path=path, paths=[])
 
 
 def add_bytes(tar, path, content, mtime):
