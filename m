From: =?utf-8?q?Laurent_Sava=C3=ABte?= <laurent@where.tf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] nixosTestRunner: cache store path length to avoid useless calls
Date: Mon, 29 Dec 2025 15:52:36 +0000
Message-ID: <475079.patch.a7bdafec10ee@nixpkgs.nixlore.dev>
In-Reply-To: <475079@nixpkgs.nixlore.dev>
References: <475079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475079/commits/a7bdafec10eeaeed19e0ee130a90726ef639ffc3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eca6071a74d8ae6805f38c47065157c8ee017829)
---
 pkgs/applications/virtualization/qemu/force-uid0-on-9p.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/qemu/force-uid0-on-9p.patch b/pkgs/applications/virtualization/qemu/force-uid0-on-9p.patch
index 33c4ffff6fe5..9ece10973758 100644
--- a/pkgs/applications/virtualization/qemu/force-uid0-on-9p.patch
+++ b/pkgs/applications/virtualization/qemu/force-uid0-on-9p.patch
@@ -9,7 +9,7 @@ index 45e9a1f9b0..494ee00c66 100644
 +static int is_in_store_path(const char *path)
 +{
 +    static char *store_path = NULL;
-+    int store_path_len = -1;
++    static ssize_t store_path_len = -1;
 +
 +    if (store_path_len == -1) {
 +        if ((store_path = getenv("NIX_STORE")) != NULL)
@@ -19,7 +19,7 @@ index 45e9a1f9b0..494ee00c66 100644
 +    }
 +
 +    if (store_path_len > 0)
-+        return strncmp(path, store_path, strlen(store_path)) == 0;
++        return strncmp(path, store_path, store_path_len) == 0;
 +    return 0;
 +}
 +
