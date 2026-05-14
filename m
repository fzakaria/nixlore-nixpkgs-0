From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginxMainline: patch CVE-2026-42926, CVE-2026-40460, CVE-2026-40701, CVE-2026-42934, CVE-2026-42945, CVE-2026-42946
Date: Thu, 14 May 2026 11:05:59 +0000
Message-ID: <520076.patch.f01a94c44b5f@nixpkgs.nixlore.dev>
In-Reply-To: <520076@nixpkgs.nixlore.dev>
References: <520076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520076/commits/f01a94c44b5fb216ddc2bd9de19806d25f76663d
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CVE-2026-40460: https://my.f5.com/manage/s/article/K000161068
- CVE-2026-40701: https://my.f5.com/manage/s/article/K000161021
- CVE-2026-42926: https://my.f5.com/manage/s/article/K000161131
- CVE-2026-42934: https://my.f5.com/manage/s/article/K000161028
- CVE-2026-42945: https://my.f5.com/manage/s/article/K000161019
- CVE-2026-42946: https://my.f5.com/manage/s/article/K000161027

Not-cherry-picked-because: Other versions than in stable, security fixes
---
 pkgs/servers/http/nginx/mainline.nix | 47 +++++++++++++++++++++++++++-
 1 file changed, 46 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/mainline.nix b/pkgs/servers/http/nginx/mainline.nix
index 5d33385c2bf1..7d09c2e947ec 100644
--- a/pkgs/servers/http/nginx/mainline.nix
+++ b/pkgs/servers/http/nginx/mainline.nix
@@ -1,6 +1,51 @@
-{ callPackage, ... }@args:
+{ callPackage, fetchpatch, ... }@args:
 
 callPackage ./generic.nix args {
   version = "1.29.7";
   hash = "sha256-Zz+PuMCWHET72UENYWGDFFNgm0QGPT8pSCU/wrVpITk=";
+  extraPatches = [
+    (fetchpatch {
+      name = "CVE-2026-40460.patch";
+      url = "https://github.com/nginx/nginx/commit/f37ec3e5d4f527e52ed5b25951ad8aa7d1ff6266.patch";
+      hash = "sha256-++hYEzMUkl3mbBMaffR2LQTYMxOR/YziNkYCVyhw2Qg=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-40701.patch";
+      url = "https://github.com/nginx/nginx/commit/71841dcedfdf46048ef5e25413fdf97a66957913.patch";
+      hash = "sha256-FzNZpEwIj76r5dpqEP6TgpSc1ywcW7ZOEQpFpwI/YZw=";
+    })
+    (fetchpatch {
+      # required for CVE-2026-42926 to apply
+      name = "proxy-fix-keepalive-http2.patch";
+      url = "https://github.com/nginx/nginx/commit/ce3362cfd5c3e1434a6151cfa585b89114389da7.patch";
+      hash = "sha256-OK2w69bsEMVh9F6W7GAEraufenvQ1fb6nZlnRw3c/z4=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-42926.patch";
+      url = "https://github.com/nginx/nginx/commit/a0e742944db64d8a547cc2e7a0ba4c2e85cd4b98.patch";
+      hash = "sha256-37zS+VynsP5Fj9ECBUbsQcH6O9T1tlpSvYXLrCZrXFY=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-42934.patch";
+      url = "https://github.com/nginx/nginx/commit/696a7f1b9198d576e6a59c1655b746fbf06561cf.patch";
+      hash = "sha256-/vjyEGysPv5VK4TZmk/gtIg9Zc5ogUXMwpBfBwe55Bc=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-42945.patch";
+      url = "https://github.com/nginx/nginx/commit/2046b45aa0c6e712c216b9075886f3f26e9b4ca9.patch";
+      hash = "sha256-VK9CXgrCIqORsaRivTZBmkoLyQhbZ07ss6nAbLNvfJM=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-42946.patch";
+      url = "https://github.com/nginx/nginx/commit/baef7fdac28e4e1fe26509b50b8d15603393e28e.patch";
+      hash = "sha256-Z1naMxxiVuDbUcvX3PiIK4CMuSSpUyzPqjix9GTwHmk=";
+    })
+    (fetchpatch {
+      # It's unclear whether this is part of the CVE fix, but is released at the same time so it's likely
+      # a good idea to pick it too.
+      name = "CVE-2026-42946-part-2.patch";
+      url = "https://github.com/nginx/nginx/commit/39d7d0ba0799fcff6baee52b6525f45739593cfd.patch";
+      hash = "sha256-6PwV0iz4kQGGBwVk9129aH+TFzbSx3QSVpp22AoKQY4=";
+    })
+  ];
 }
