From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginxStable: patch CVE-2026-40460, CVE-2026-40701, CVE-2026-42934, CVE-2026-42945, CVE-2026-42946
Date: Thu, 14 May 2026 11:05:58 +0000
Message-ID: <520076.patch.4a904ff44a19@nixpkgs.nixlore.dev>
In-Reply-To: <520076@nixpkgs.nixlore.dev>
References: <520076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520076/commits/4a904ff44a190a211342d16408ea9702c56106b0
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CVE-2026-40460: https://my.f5.com/manage/s/article/K000161068
- CVE-2026-40701: https://my.f5.com/manage/s/article/K000161021
- CVE-2026-42934: https://my.f5.com/manage/s/article/K000161028
- CVE-2026-42945: https://my.f5.com/manage/s/article/K000161019
- CVE-2026-42946: https://my.f5.com/manage/s/article/K000161027

Not-cherry-picked-because: Other versions than in stable, security fixes
---
 pkgs/servers/http/nginx/stable.nix | 36 +++++++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/stable.nix b/pkgs/servers/http/nginx/stable.nix
index 7191c6d93fd3..2c8e25ed5ca9 100644
--- a/pkgs/servers/http/nginx/stable.nix
+++ b/pkgs/servers/http/nginx/stable.nix
@@ -1,6 +1,40 @@
-{ callPackage, ... }@args:
+{ callPackage, fetchpatch, ... }@args:
 
 callPackage ./generic.nix args {
   version = "1.28.3";
   hash = "sha256-LJapRr+wiCohdE7UKXcKISOuGCjHxIZlCSmT3e6RqRg=";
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
