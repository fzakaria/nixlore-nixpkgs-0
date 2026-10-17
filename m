From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] busybox: add patch for CVE-2025-46394
Date: Sat, 17 Oct 2026 19:10:21 +0000
Message-ID: <575361.patch.283444cd54ff@nixpkgs.nixlore.dev>
In-Reply-To: <575361@nixpkgs.nixlore.dev>
References: <575361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575361/commits/283444cd54ffb6ca5065399410ff4c1daa47e047
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/os-specific/linux/busybox/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index dc5557fd7f1c..8e5df9cc7c52 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -118,6 +118,14 @@ stdenv.mkDerivation (finalAttrs: {
     # [PATCH v2 1/1] wget: don't allow control characters or spaces in the URL
     # https://lists.busybox.net/pipermail/busybox/2025-November/091840.html
     ./CVE-2025-60876.patch
+
+    # archival/libarchive: sanitize filenames on output (CVE-2025-46394)
+    # https://bugs.busybox.net/show_bug.cgi?id=16018
+    (fetchpatch {
+      name = "CVE-2025-46394.patch";
+      url = "https://github.com/vda-linux/busybox_mirror/commit/f5e1bf966b19ea1821f00a8c9ecd7774598689b4.patch";
+      hash = "sha256-BNAF25DpkxjJpu2nA0chOwPuadPzVUcaoAJMLRQCUik=";
+    })
   ]
   ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) ./clang-cross.patch;
 
