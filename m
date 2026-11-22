From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] streamLayeredImage: sanitize customisation layer outer tar metadata
Date: Sun, 22 Nov 2026 14:23:00 +0000
Message-ID: <591746.patch.19b72c16616a@nixpkgs.nixlore.dev>
In-Reply-To: <591746@nixpkgs.nixlore.dev>
References: <591746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591746/commits/19b72c16616a65c0ff8939293803c8827c194835
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Group name for gid 0 can differ between the systems where nix runs,
ensure that tar header stays deterministic by sanitizing uid, gid,
uname and gname.
---
 pkgs/build-support/docker/stream_layered_image.py | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
index c042fd840079..ab90fba6ef43 100644
--- a/pkgs/build-support/docker/stream_layered_image.py
+++ b/pkgs/build-support/docker/stream_layered_image.py
@@ -281,6 +281,10 @@ def add_customisation_layer(target_tar, customisation_layer, mtime):
     tarinfo = target_tar.gettarinfo(layer_path)
     tarinfo.name = path
     tarinfo.mtime = mtime
+    tarinfo.uid = 0
+    tarinfo.gid = 0
+    tarinfo.uname = ""
+    tarinfo.gname = ""
 
     with open(layer_path, "rb") as f:
         target_tar.addfile(tarinfo, f)
