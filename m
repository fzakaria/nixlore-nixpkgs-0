From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: Fix AV1 decoding artifacts with new amdgpu firmware
Date: Wed, 19 Aug 2026 04:54:42 +0000
Message-ID: <554179.patch.df436ab370f5@nixpkgs.nixlore.dev>
In-Reply-To: <554179@nixpkgs.nixlore.dev>
References: <554179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554179/commits/df436ab370f503ddd861d108520774262ac2b258
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch series fixes a quantization matrix corruption issue with
hardware AV1 decoding, exposed by the linux-firmware 20260810 upgrade.
Upstream merged it to main, staging/26.2, and staging/26.1.

https://gitlab.freedesktop.org/drm/amd/-/work_items/5615
https://gitlab.freedesktop.org/mesa/mesa/-/work_items/16090
https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/43787

Fixes #553701.

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/development/libraries/mesa/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 50094b9f3ca9..fbe7724bea99 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -7,6 +7,7 @@
   expat,
   fetchCrate,
   fetchFromGitLab,
+  fetchpatch,
   file,
   flex,
   glslang,
@@ -153,6 +154,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./opencl.patch
+    # radv/video: Fix AV1 decode qmatrix params
+    # https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/43787 (merged)
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/mesa/mesa/-/commit/d298e30ad819e92680c3b098c261e9642a4b1602.patch";
+      hash = "sha256-rBm4L34zNhlmq2V6qUSDaE+ZjDed3MzK7picuWBHcTA=";
+    })
+    # radeonsi/mm: Fix AV1 decode qmatrix params
+    # https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/43787 (merged)
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/mesa/mesa/-/commit/3c4d3e46d19f2f4e951f3ae059543b03592f7944.patch";
+      hash = "sha256-TmAHV+9URKd4QRVBi/PoZSoinMNlYvzKhIYHAUtgXV4=";
+    })
   ];
 
   postPatch = ''
