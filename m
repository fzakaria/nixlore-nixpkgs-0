From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] zlib: backport fix for CVE-2026-85091
Date: Sun, 18 Oct 2026 05:20:37 +0000
Message-ID: <575490.patch.b1cd03f26d8e@nixpkgs.nixlore.dev>
In-Reply-To: <575490@nixpkgs.nixlore.dev>
References: <575490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575490/commits/b1cd03f26d8eab3a89053597a06c791ace3757af
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/madler/zlib/commit/df84af25dc1942490e1d1c899a07619152a46148
(cherry picked from commit bdac6308f02a969f29125a8b0f648b86d2d1b947)
---
 .../libraries/zlib/cve-2026-85091.patch       | 27 +++++++++++++++++++
 pkgs/development/libraries/zlib/default.nix   |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/zlib/cve-2026-85091.patch

diff --git a/pkgs/development/libraries/zlib/cve-2026-85091.patch b/pkgs/development/libraries/zlib/cve-2026-85091.patch
new file mode 100644
index 000000000000..49f6b63108c2
--- /dev/null
+++ b/pkgs/development/libraries/zlib/cve-2026-85091.patch
@@ -0,0 +1,27 @@
+From df84af25dc1942490e1d1c899a07619152a46148 Mon Sep 17 00:00:00 2001
+From: Mark Adler <git@madler.net>
+Date: Wed, 16 Sep 2026 16:26:14 -0700
+Subject: [PATCH] Fix buffer overflow bug in non-blocking gzwrite.
+
+This addresses CVE-2026-85091.
+---
+ gzwrite.c | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/gzwrite.c b/gzwrite.c
+index b217b85ce..512329244 100644
+--- a/gzwrite.c
++++ b/gzwrite.c
+@@ -242,8 +242,11 @@ local z_size_t gz_write(gz_statep state, voidpc buf, z_size_t len) {
+             n -= state->strm.avail_in;
+             state->x.pos += n;
+             len -= n;
+-            if (ret == -1)
++            if (ret == -1) {
++                state->strm.avail_in = 0;
++                state->strm.next_in = state->in;
+                 return state->again ? put - len : 0;
++            }
+         } while (len);
+     }
+ 
diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index d1ade7177909..6a31f4dbae59 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -49,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
   # https://github.com/madler/zlib/pull/1171
   patches = [
     ./export-variable.patch
+    # CVE-2026-85091: buffer overflow in non-blocking gzwrite
+    ./cve-2026-85091.patch
   ];
 
   postPatch = ''
