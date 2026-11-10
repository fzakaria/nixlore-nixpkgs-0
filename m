From: "Luke Curley" <432854+kixelated@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] playwright-driver: 1.64.1 -> 1.65.0
Date: Tue, 10 Nov 2026 00:07:00 +0000
Message-ID: <585789.patch.a73bf9a0c007@nixpkgs.nixlore.dev>
In-Reply-To: <585789@nixpkgs.nixlore.dev>
References: <585789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585789/commits/a73bf9a0c007ecd4a52dede60b7aa83d5e45cafc
X-GitHub-Login: kixelated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/development/web/playwright/browsers.json      | 14 +++++++-------
 .../web/playwright/chromium-headless-shell.nix     |  6 +++---
 pkgs/development/web/playwright/chromium.nix       |  6 +++---
 pkgs/development/web/playwright/driver.nix         |  6 +++---
 pkgs/development/web/playwright/firefox.nix        |  6 +++---
 pkgs/development/web/playwright/webkit.nix         |  6 +++---
 6 files changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/web/playwright/browsers.json b/pkgs/development/web/playwright/browsers.json
index 39812da157d0..430ef7f11690 100644
--- a/pkgs/development/web/playwright/browsers.json
+++ b/pkgs/development/web/playwright/browsers.json
@@ -2,22 +2,22 @@
   "comment": "This file is kept up to date via update.sh",
   "browsers": {
     "chromium": {
-      "revision": "1248",
-      "browserVersion": "156.0.8078.4",
+      "revision": "1254",
+      "browserVersion": "158.0.8127.18",
       "title": "Chrome for Testing"
     },
     "chromium-headless-shell": {
-      "revision": "1248",
-      "browserVersion": "156.0.8078.4",
+      "revision": "1254",
+      "browserVersion": "158.0.8127.18",
       "title": "Chrome Headless Shell"
     },
     "firefox": {
-      "revision": "1555",
-      "browserVersion": "157.0",
+      "revision": "1572",
+      "browserVersion": "159.0",
       "title": "Firefox"
     },
     "webkit": {
-      "revision": "2370",
+      "revision": "2388",
       "browserVersion": "27.2",
       "title": "WebKit"
     },
diff --git a/pkgs/development/web/playwright/chromium-headless-shell.nix b/pkgs/development/web/playwright/chromium-headless-shell.nix
index 5e7eccabaa53..68c6871664fc 100644
--- a/pkgs/development/web/playwright/chromium-headless-shell.nix
+++ b/pkgs/development/web/playwright/chromium-headless-shell.nix
@@ -36,8 +36,8 @@ let
       inherit (download) url stripRoot;
       hash =
         {
-          x86_64-linux = "sha256-Qiz/wZA9AsYfqsEej5zfNxVcieu20J2m4XVFRA34Bi4=";
-          aarch64-linux = "sha256-I7gSc1J6+KJbRiANE997p34vAQj62bF3CQn0LZFTsqA=";
+          x86_64-linux = "sha256-CJB0HhSaPLj84F9wPn633mn4JzR6IyJcW4QK21YSMnY=";
+          aarch64-linux = "sha256-SqW6vOF+X7XbWVAdmezjL1xPufEF6B69IoDKiB8lql4=";
         }
         .${system} or throwSystem;
     };
@@ -72,7 +72,7 @@ let
     inherit (download) url stripRoot;
     hash =
       {
-        aarch64-darwin = "sha256-47hkERfQBDHWjD6VFwQNVCAXK1a+5uWKmNwialEESso=";
+        aarch64-darwin = "sha256-du/uCxVK8RTqRC+m5rqiVC8J0rX5EZj9YGHAyo7L0Ik=";
       }
       .${system} or throwSystem;
   };
diff --git a/pkgs/development/web/playwright/chromium.nix b/pkgs/development/web/playwright/chromium.nix
index d201c38612ec..4763478c9382 100644
--- a/pkgs/development/web/playwright/chromium.nix
+++ b/pkgs/development/web/playwright/chromium.nix
@@ -63,8 +63,8 @@ let
       inherit (download) url stripRoot;
       hash =
         {
-          x86_64-linux = "sha256-ktGPsC2JiQp7cSmZAMU91/cii5vurBLf4CNgfM5BJtE=";
-          aarch64-linux = "sha256-awvDm4aFRud/XzSeAuxONCclwzw8t+BZ8uCOFtWUEQw=";
+          x86_64-linux = "sha256-2tXkM8xiP4vn7zAG24LWqB8pMlFZD/gueiNlNY46j2M=";
+          aarch64-linux = "sha256-ptxdNg/7psmgOqC2TqoCS1Rzm25KxXAReMcOINmY8RA=";
         }
         .${system} or throwSystem;
     };
@@ -130,7 +130,7 @@ let
     inherit (download) url stripRoot;
     hash =
       {
-        aarch64-darwin = "sha256-utaf65JcLlAXmXCxChPWi5YxbYQA77IYvgFNgW1ALtQ=";
+        aarch64-darwin = "sha256-Uo0630DanBs7HIi9InF+KRe+OBbal0jgVsH2wSHvdWw=";
       }
       .${system} or throwSystem;
   };
diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
index 9d2152e52234..07bdb499cafe 100644
--- a/pkgs/development/web/playwright/driver.nix
+++ b/pkgs/development/web/playwright/driver.nix
@@ -19,13 +19,13 @@ let
   throwSystem = throw "Unsupported system: ${system}";
   browsersJSON = (lib.importJSON ./browsers.json).browsers;
 
-  version = "1.64.1";
+  version = "1.65.0";
 
   src = fetchFromGitHub {
     owner = "Microsoft";
     repo = "playwright";
     rev = "v${version}";
-    hash = "sha256-oWpJTU3Sob674bLfz0gfHK+vqOoYhK1wmYmVKhsPitM=";
+    hash = "sha256-wE+ZAzphSpmvjseKP9zUJYJl97gyEXfz6ufImH44b2U=";
   };
 
   playwright = buildNpmPackage {
@@ -33,7 +33,7 @@ let
     inherit version src;
 
     sourceRoot = "${src.name}"; # update.sh depends on sourceRoot presence
-    npmDepsHash = "sha256-a1MGKwKKHYEECsUa4kUlutMMJ8QSeTptBmUPSheIcUg=";
+    npmDepsHash = "sha256-jm/uT58P99UQnmlRhDnEcj3Y3qwvxBEAOnabj0pFyKs=";
 
     nativeBuildInputs = [
       cacert
diff --git a/pkgs/development/web/playwright/firefox.nix b/pkgs/development/web/playwright/firefox.nix
index dad3005051e0..92e9e1d90253 100644
--- a/pkgs/development/web/playwright/firefox.nix
+++ b/pkgs/development/web/playwright/firefox.nix
@@ -19,8 +19,8 @@ let
       inherit (download) url stripRoot;
       hash =
         {
-          x86_64-linux = "sha256-/jJgGzxaH1TD4iQyempHcrW63mN1FOqfH6ODv7CsWYI=";
-          aarch64-linux = "sha256-TeM4JS8dR+G/01Kw+r1v5pAuAndNpiFpyt9AAHtrBpA=";
+          x86_64-linux = "sha256-ucbiiO5F8NJAkELa5fkPtmrUEbJ/EgQzJSAEeLpjAqQ=";
+          aarch64-linux = "sha256-H2WU+P1XuXrSs2qZwNIkAOP2o5KS76SvALEZ/YuEHSs=";
         }
         .${system} or throwSystem;
     };
@@ -42,7 +42,7 @@ let
     inherit (download) url stripRoot;
     hash =
       {
-        aarch64-darwin = "sha256-Yo+y0ISDe8/iG2MsbmZklTcz+HjdblO2lunrpejauks=";
+        aarch64-darwin = "sha256-Hb3JLggEQzrNFGrmCQHN4QbGQXCifHL6SYOtQtVLPH4=";
       }
       .${system} or throwSystem;
   };
diff --git a/pkgs/development/web/playwright/webkit.nix b/pkgs/development/web/playwright/webkit.nix
index 5d252b40be05..5e25806c36eb 100644
--- a/pkgs/development/web/playwright/webkit.nix
+++ b/pkgs/development/web/playwright/webkit.nix
@@ -130,8 +130,8 @@ let
       inherit (download) url stripRoot;
       hash =
         {
-          x86_64-linux = "sha256-vqPJo+bzhXd0Q/to1l5/3d/xd4k+59h9tGZ+GQvWUP4=";
-          aarch64-linux = "sha256-uhjq+K0R7IRsG6imuaNOq5ubnGh0Y2C3SOoYA54nnUE=";
+          x86_64-linux = "sha256-k/US+kNcu52gtDop/T9hFIlWiVZ9qiMAfrvZHHvUwOw=";
+          aarch64-linux = "sha256-ZuWcqYlwUbzN0u2HXy+RrTH5PFAXhn1JWi3nWIt6hwo=";
         }
         .${system} or throwSystem;
     };
@@ -206,7 +206,7 @@ let
     inherit (download) url stripRoot;
     hash =
       {
-        aarch64-darwin = "sha256-4Y1ojbFTuNZhwx8a8JXkEv6+vejvoATQrhL/wPGJdNI=";
+        aarch64-darwin = "sha256-SF87SDhsGdJUWbUY1AFoTWi+AURiOmksP7cr5+poCFA=";
       }
       .${system} or throwSystem;
   };
