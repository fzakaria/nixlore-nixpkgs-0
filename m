From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] rquickshare: pin pnpm to v10
Date: Wed, 17 Jun 2026 02:19:23 +0000
Message-ID: <532521.patch.759849856539@nixpkgs.nixlore.dev>
In-Reply-To: <532521@nixpkgs.nixlore.dev>
References: <532521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532521/commits/7598498565392792584df8c4ef9f5ff50ed14c34
X-GitHub-Login: lebensterben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e91e36f9f2e60ea2f059a37a771b8319b2ace958)
---
 ...ck-file-tauri-minor-verison-mismatch.patch | 168 ------------------
 ...ck-file-tauri-minor-version-mismatch.patch | 168 ++++++++++++++++++
 pkgs/by-name/rq/rquickshare/package.nix       |  19 +-
 ...ve-duplicate-versions-of-sys-metrics.patch | 114 ------------
 4 files changed, 179 insertions(+), 290 deletions(-)
 delete mode 100644 pkgs/by-name/rq/rquickshare/fix-pnpm-lock-file-tauri-minor-verison-mismatch.patch
 create mode 100644 pkgs/by-name/rq/rquickshare/fix-pnpm-lock-file-tauri-minor-version-mismatch.patch
 delete mode 100644 pkgs/by-name/rq/rquickshare/remove-duplicate-versions-of-sys-metrics.patch

diff --git a/pkgs/by-name/rq/rquickshare/fix-pnpm-lock-file-tauri-minor-verison-mismatch.patch b/pkgs/by-name/rq/rquickshare/fix-pnpm-lock-file-tauri-minor-verison-mismatch.patch
deleted file mode 100644
index 6efa8c0da1d9..000000000000
--- a/pkgs/by-name/rq/rquickshare/fix-pnpm-lock-file-tauri-minor-verison-mismatch.patch
+++ /dev/null
@@ -1,168 +0,0 @@
-diff --git a/app/main/package.json b/app/main/package.json
-index c86974c..3d892d4 100644
---- a/app/main/package.json
-+++ b/app/main/package.json
-@@ -18,13 +18,13 @@
-   },
-   "dependencies": {
-     "@martichou/core_lib": "link:../../core_lib",
--    "@tauri-apps/api": "^2.0.3",
--    "@tauri-apps/plugin-autostart": "^2.0.0",
--    "@tauri-apps/plugin-clipboard-manager": "^2.0.0",
--    "@tauri-apps/plugin-dialog": "^2.0.1",
--    "@tauri-apps/plugin-notification": "^2.0.0",
--    "@tauri-apps/plugin-shell": "^2.0.1",
--    "@tauri-apps/plugin-store": "^2.1.0",
-+    "@tauri-apps/api": "~2.2.0",
-+    "@tauri-apps/plugin-autostart": "~2.2.0",
-+    "@tauri-apps/plugin-clipboard-manager": "~2.2.0",
-+    "@tauri-apps/plugin-dialog": "~2.2.0",
-+    "@tauri-apps/plugin-notification": "~2.2.0",
-+    "@tauri-apps/plugin-shell": "~2.2.0",
-+    "@tauri-apps/plugin-store": "~2.2.0",
-     "pinia": "^2.2.6",
-     "semver": "^7.6.3",
-     "vue": "3.5.12"
-diff --git a/app/main/pnpm-lock.yaml b/app/main/pnpm-lock.yaml
-index a03fc6f..521274d 100644
---- a/app/main/pnpm-lock.yaml
-+++ b/app/main/pnpm-lock.yaml
-@@ -12,26 +12,26 @@ importers:
-         specifier: link:../../core_lib
-         version: link:../../core_lib
-       '@tauri-apps/api':
--        specifier: ^2.0.3
--        version: 2.0.3
-+        specifier: ~2.2.0
-+        version: 2.2.0
-       '@tauri-apps/plugin-autostart':
--        specifier: ^2.0.0
--        version: 2.0.0
-+        specifier: ~2.2.0
-+        version: 2.2.0
-       '@tauri-apps/plugin-clipboard-manager':
--        specifier: ^2.0.0
--        version: 2.0.0
-+        specifier: ~2.2.0
-+        version: 2.2.3
-       '@tauri-apps/plugin-dialog':
--        specifier: ^2.0.1
--        version: 2.0.1
-+        specifier: ~2.2.0
-+        version: 2.2.2
-       '@tauri-apps/plugin-notification':
--        specifier: ^2.0.0
--        version: 2.0.0
-+        specifier: ~2.2.0
-+        version: 2.2.3
-       '@tauri-apps/plugin-shell':
--        specifier: ^2.0.1
--        version: 2.0.1
-+        specifier: ~2.2.0
-+        version: 2.2.2
-       '@tauri-apps/plugin-store':
--        specifier: ^2.1.0
--        version: 2.1.0
-+        specifier: ~2.2.0
-+        version: 2.2.1
-       pinia:
-         specifier: ^2.2.6
-         version: 2.2.6(typescript@5.6.3)(vue@3.5.12(typescript@5.6.3))
-@@ -514,8 +514,8 @@ packages:
-     peerDependencies:
-       tailwindcss: '>=3.0.0 || insiders || >=4.0.0-alpha.20'
- 
--  '@tauri-apps/api@2.0.3':
--    resolution: {integrity: sha512-840qk6n8rbXBXMA5/aAgTYsg5JAubKO0nXw5wf7IzGnUuYKGbB4oFBIZtXOIWy+E0kNTDI3qhq5iqsoMJfwp8g==}
-+  '@tauri-apps/api@2.2.0':
-+    resolution: {integrity: sha512-R8epOeZl1eJEl603aUMIGb4RXlhPjpgxbGVEaqY+0G5JG9vzV/clNlzTeqc+NLYXVqXcn8mb4c5b9pJIUDEyAg==}
- 
-   '@tauri-apps/cli-darwin-arm64@2.0.4':
-     resolution: {integrity: sha512-siH7rOHobb16rPbc11k64p1mxIpiRCkWmzs2qmL5IX21Gx9K5onI3Tk67Oqpf2uNupbYzItrOttaDT4NHFC7tw==}
-@@ -582,23 +582,23 @@ packages:
-     engines: {node: '>= 10'}
-     hasBin: true
- 
--  '@tauri-apps/plugin-autostart@2.0.0':
--    resolution: {integrity: sha512-NEwOQWVasZ8RczXkMLNJokRDujneuMH/UFA5t84DLkbNZUmiD3G7HZWhgSd1YQ0BFU9h9w+h2B/py3y6bzWg4Q==}
-+  '@tauri-apps/plugin-autostart@2.2.0':
-+    resolution: {integrity: sha512-TzVcDZdOvdot0avkpstUWJKKEl4cyxLpFB9DZZRW5zH8k+Bv8IVJmO0zyYuw+7oKlGdHOINbD/7Je7GHMViw5w==}
- 
--  '@tauri-apps/plugin-clipboard-manager@2.0.0':
--    resolution: {integrity: sha512-V1sXmbjnwfXt/r48RJMwfUmDMSaP/8/YbH4CLNxt+/sf1eHlIP8PRFdFDQwLN0cNQKu2rqQVbG/Wc/Ps6cDUhw==}
-+  '@tauri-apps/plugin-clipboard-manager@2.2.3':
-+    resolution: {integrity: sha512-myZTLyBpJ9gnDsywtdgRpAYLxEtSVaJa11s1xoiB6w8cjFtG2/znas4Cz3vqYigJkY0A57tyZUE6tjxavIAzgw==}
- 
--  '@tauri-apps/plugin-dialog@2.0.1':
--    resolution: {integrity: sha512-fnUrNr6EfvTqdls/ufusU7h6UbNFzLKvHk/zTuOiBq01R3dTODqwctZlzakdbfSp/7pNwTKvgKTAgl/NAP/Z0Q==}
-+  '@tauri-apps/plugin-dialog@2.2.2':
-+    resolution: {integrity: sha512-Pm9qnXQq8ZVhAMFSEPwxvh+nWb2mk7LASVlNEHYaksHvcz8P6+ElR5U5dNL9Ofrm+uwhh1/gYKWswK8JJJAh6A==}
- 
--  '@tauri-apps/plugin-notification@2.0.0':
--    resolution: {integrity: sha512-6qEDYJS7mgXZWLXA0EFL+DVCJh8sJlzSoyw6B50pxhLPVFjc5Vr5DVzl5W3mUHaYhod5wsC984eQnlCCGqxYDA==}
-+  '@tauri-apps/plugin-notification@2.2.3':
-+    resolution: {integrity: sha512-IlMdSVFsrKg0eIHBloFFosnWbbz6JdwBywfZrYZnE1+acgXvNS3T1YB5w9R6UXw+KKQ94ODBu7JF7a1YUiAK6A==}
- 
--  '@tauri-apps/plugin-shell@2.0.1':
--    resolution: {integrity: sha512-akU1b77sw3qHiynrK0s930y8zKmcdrSD60htjH+mFZqv5WaakZA/XxHR3/sF1nNv9Mgmt/Shls37HwnOr00aSw==}
-+  '@tauri-apps/plugin-shell@2.2.2':
-+    resolution: {integrity: sha512-fg9XKWfzRQsN8p+Zrk82WeHvXFvGVnG0/mTlujQdLWNnO5cM6WD9qCrHbFytScVS+WhmRAkuypQPcxeKKl3VBg==}
- 
--  '@tauri-apps/plugin-store@2.1.0':
--    resolution: {integrity: sha512-GADqrc17opUKYIAKnGHIUgEeTZ2wJGu1ZITKQ1WMuOFdv8fvXRFBAqsqPjE3opgWohbczX6e1NpwmZK1AnuWVw==}
-+  '@tauri-apps/plugin-store@2.2.1':
-+    resolution: {integrity: sha512-/hPafeliMe0tMc8NB9tSlkAH+Ww3H7BGD8NycjfY6QBM//0jSoqCO1QGdngPxugeF5NgUNspsVkpvpTz1lLAVQ==}
- 
-   '@types/cacheable-request@6.0.3':
-     resolution: {integrity: sha512-IQ3EbTzGxIigb1I3qPZc1rWJnH0BmSKv5QYTalEwweFvyBDLSAe24zP0le/hyi7ecGfZVlIVAg4BZqb8WBwKqw==}
-@@ -2671,7 +2671,7 @@ snapshots:
-       postcss-selector-parser: 6.0.10
-       tailwindcss: 3.4.14
- 
--  '@tauri-apps/api@2.0.3': {}
-+  '@tauri-apps/api@2.2.0': {}
- 
-   '@tauri-apps/cli-darwin-arm64@2.0.4':
-     optional: true
-@@ -2716,29 +2716,29 @@ snapshots:
-       '@tauri-apps/cli-win32-ia32-msvc': 2.0.4
-       '@tauri-apps/cli-win32-x64-msvc': 2.0.4
- 
--  '@tauri-apps/plugin-autostart@2.0.0':
-+  '@tauri-apps/plugin-autostart@2.2.0':
-     dependencies:
--      '@tauri-apps/api': 2.0.3
-+      '@tauri-apps/api': 2.2.0
- 
--  '@tauri-apps/plugin-clipboard-manager@2.0.0':
-+  '@tauri-apps/plugin-clipboard-manager@2.2.3':
-     dependencies:
--      '@tauri-apps/api': 2.0.3
-+      '@tauri-apps/api': 2.2.0
- 
--  '@tauri-apps/plugin-dialog@2.0.1':
-+  '@tauri-apps/plugin-dialog@2.2.2':
-     dependencies:
--      '@tauri-apps/api': 2.0.3
-+      '@tauri-apps/api': 2.2.0
- 
--  '@tauri-apps/plugin-notification@2.0.0':
-+  '@tauri-apps/plugin-notification@2.2.3':
-     dependencies:
--      '@tauri-apps/api': 2.0.3
-+      '@tauri-apps/api': 2.2.0
- 
--  '@tauri-apps/plugin-shell@2.0.1':
-+  '@tauri-apps/plugin-shell@2.2.2':
-     dependencies:
--      '@tauri-apps/api': 2.0.3
-+      '@tauri-apps/api': 2.2.0
- 
--  '@tauri-apps/plugin-store@2.1.0':
-+  '@tauri-apps/plugin-store@2.2.1':
-     dependencies:
--      '@tauri-apps/api': 2.0.3
-+      '@tauri-apps/api': 2.2.0
- 
-   '@types/cacheable-request@6.0.3':
-     dependencies:
diff --git a/pkgs/by-name/rq/rquickshare/fix-pnpm-lock-file-tauri-minor-version-mismatch.patch b/pkgs/by-name/rq/rquickshare/fix-pnpm-lock-file-tauri-minor-version-mismatch.patch
new file mode 100644
index 000000000000..6efa8c0da1d9
--- /dev/null
+++ b/pkgs/by-name/rq/rquickshare/fix-pnpm-lock-file-tauri-minor-version-mismatch.patch
@@ -0,0 +1,168 @@
+diff --git a/app/main/package.json b/app/main/package.json
+index c86974c..3d892d4 100644
+--- a/app/main/package.json
++++ b/app/main/package.json
+@@ -18,13 +18,13 @@
+   },
+   "dependencies": {
+     "@martichou/core_lib": "link:../../core_lib",
+-    "@tauri-apps/api": "^2.0.3",
+-    "@tauri-apps/plugin-autostart": "^2.0.0",
+-    "@tauri-apps/plugin-clipboard-manager": "^2.0.0",
+-    "@tauri-apps/plugin-dialog": "^2.0.1",
+-    "@tauri-apps/plugin-notification": "^2.0.0",
+-    "@tauri-apps/plugin-shell": "^2.0.1",
+-    "@tauri-apps/plugin-store": "^2.1.0",
++    "@tauri-apps/api": "~2.2.0",
++    "@tauri-apps/plugin-autostart": "~2.2.0",
++    "@tauri-apps/plugin-clipboard-manager": "~2.2.0",
++    "@tauri-apps/plugin-dialog": "~2.2.0",
++    "@tauri-apps/plugin-notification": "~2.2.0",
++    "@tauri-apps/plugin-shell": "~2.2.0",
++    "@tauri-apps/plugin-store": "~2.2.0",
+     "pinia": "^2.2.6",
+     "semver": "^7.6.3",
+     "vue": "3.5.12"
+diff --git a/app/main/pnpm-lock.yaml b/app/main/pnpm-lock.yaml
+index a03fc6f..521274d 100644
+--- a/app/main/pnpm-lock.yaml
++++ b/app/main/pnpm-lock.yaml
+@@ -12,26 +12,26 @@ importers:
+         specifier: link:../../core_lib
+         version: link:../../core_lib
+       '@tauri-apps/api':
+-        specifier: ^2.0.3
+-        version: 2.0.3
++        specifier: ~2.2.0
++        version: 2.2.0
+       '@tauri-apps/plugin-autostart':
+-        specifier: ^2.0.0
+-        version: 2.0.0
++        specifier: ~2.2.0
++        version: 2.2.0
+       '@tauri-apps/plugin-clipboard-manager':
+-        specifier: ^2.0.0
+-        version: 2.0.0
++        specifier: ~2.2.0
++        version: 2.2.3
+       '@tauri-apps/plugin-dialog':
+-        specifier: ^2.0.1
+-        version: 2.0.1
++        specifier: ~2.2.0
++        version: 2.2.2
+       '@tauri-apps/plugin-notification':
+-        specifier: ^2.0.0
+-        version: 2.0.0
++        specifier: ~2.2.0
++        version: 2.2.3
+       '@tauri-apps/plugin-shell':
+-        specifier: ^2.0.1
+-        version: 2.0.1
++        specifier: ~2.2.0
++        version: 2.2.2
+       '@tauri-apps/plugin-store':
+-        specifier: ^2.1.0
+-        version: 2.1.0
++        specifier: ~2.2.0
++        version: 2.2.1
+       pinia:
+         specifier: ^2.2.6
+         version: 2.2.6(typescript@5.6.3)(vue@3.5.12(typescript@5.6.3))
+@@ -514,8 +514,8 @@ packages:
+     peerDependencies:
+       tailwindcss: '>=3.0.0 || insiders || >=4.0.0-alpha.20'
+ 
+-  '@tauri-apps/api@2.0.3':
+-    resolution: {integrity: sha512-840qk6n8rbXBXMA5/aAgTYsg5JAubKO0nXw5wf7IzGnUuYKGbB4oFBIZtXOIWy+E0kNTDI3qhq5iqsoMJfwp8g==}
++  '@tauri-apps/api@2.2.0':
++    resolution: {integrity: sha512-R8epOeZl1eJEl603aUMIGb4RXlhPjpgxbGVEaqY+0G5JG9vzV/clNlzTeqc+NLYXVqXcn8mb4c5b9pJIUDEyAg==}
+ 
+   '@tauri-apps/cli-darwin-arm64@2.0.4':
+     resolution: {integrity: sha512-siH7rOHobb16rPbc11k64p1mxIpiRCkWmzs2qmL5IX21Gx9K5onI3Tk67Oqpf2uNupbYzItrOttaDT4NHFC7tw==}
+@@ -582,23 +582,23 @@ packages:
+     engines: {node: '>= 10'}
+     hasBin: true
+ 
+-  '@tauri-apps/plugin-autostart@2.0.0':
+-    resolution: {integrity: sha512-NEwOQWVasZ8RczXkMLNJokRDujneuMH/UFA5t84DLkbNZUmiD3G7HZWhgSd1YQ0BFU9h9w+h2B/py3y6bzWg4Q==}
++  '@tauri-apps/plugin-autostart@2.2.0':
++    resolution: {integrity: sha512-TzVcDZdOvdot0avkpstUWJKKEl4cyxLpFB9DZZRW5zH8k+Bv8IVJmO0zyYuw+7oKlGdHOINbD/7Je7GHMViw5w==}
+ 
+-  '@tauri-apps/plugin-clipboard-manager@2.0.0':
+-    resolution: {integrity: sha512-V1sXmbjnwfXt/r48RJMwfUmDMSaP/8/YbH4CLNxt+/sf1eHlIP8PRFdFDQwLN0cNQKu2rqQVbG/Wc/Ps6cDUhw==}
++  '@tauri-apps/plugin-clipboard-manager@2.2.3':
++    resolution: {integrity: sha512-myZTLyBpJ9gnDsywtdgRpAYLxEtSVaJa11s1xoiB6w8cjFtG2/znas4Cz3vqYigJkY0A57tyZUE6tjxavIAzgw==}
+ 
+-  '@tauri-apps/plugin-dialog@2.0.1':
+-    resolution: {integrity: sha512-fnUrNr6EfvTqdls/ufusU7h6UbNFzLKvHk/zTuOiBq01R3dTODqwctZlzakdbfSp/7pNwTKvgKTAgl/NAP/Z0Q==}
++  '@tauri-apps/plugin-dialog@2.2.2':
++    resolution: {integrity: sha512-Pm9qnXQq8ZVhAMFSEPwxvh+nWb2mk7LASVlNEHYaksHvcz8P6+ElR5U5dNL9Ofrm+uwhh1/gYKWswK8JJJAh6A==}
+ 
+-  '@tauri-apps/plugin-notification@2.0.0':
+-    resolution: {integrity: sha512-6qEDYJS7mgXZWLXA0EFL+DVCJh8sJlzSoyw6B50pxhLPVFjc5Vr5DVzl5W3mUHaYhod5wsC984eQnlCCGqxYDA==}
++  '@tauri-apps/plugin-notification@2.2.3':
++    resolution: {integrity: sha512-IlMdSVFsrKg0eIHBloFFosnWbbz6JdwBywfZrYZnE1+acgXvNS3T1YB5w9R6UXw+KKQ94ODBu7JF7a1YUiAK6A==}
+ 
+-  '@tauri-apps/plugin-shell@2.0.1':
+-    resolution: {integrity: sha512-akU1b77sw3qHiynrK0s930y8zKmcdrSD60htjH+mFZqv5WaakZA/XxHR3/sF1nNv9Mgmt/Shls37HwnOr00aSw==}
++  '@tauri-apps/plugin-shell@2.2.2':
++    resolution: {integrity: sha512-fg9XKWfzRQsN8p+Zrk82WeHvXFvGVnG0/mTlujQdLWNnO5cM6WD9qCrHbFytScVS+WhmRAkuypQPcxeKKl3VBg==}
+ 
+-  '@tauri-apps/plugin-store@2.1.0':
+-    resolution: {integrity: sha512-GADqrc17opUKYIAKnGHIUgEeTZ2wJGu1ZITKQ1WMuOFdv8fvXRFBAqsqPjE3opgWohbczX6e1NpwmZK1AnuWVw==}
++  '@tauri-apps/plugin-store@2.2.1':
++    resolution: {integrity: sha512-/hPafeliMe0tMc8NB9tSlkAH+Ww3H7BGD8NycjfY6QBM//0jSoqCO1QGdngPxugeF5NgUNspsVkpvpTz1lLAVQ==}
+ 
+   '@types/cacheable-request@6.0.3':
+     resolution: {integrity: sha512-IQ3EbTzGxIigb1I3qPZc1rWJnH0BmSKv5QYTalEwweFvyBDLSAe24zP0le/hyi7ecGfZVlIVAg4BZqb8WBwKqw==}
+@@ -2671,7 +2671,7 @@ snapshots:
+       postcss-selector-parser: 6.0.10
+       tailwindcss: 3.4.14
+ 
+-  '@tauri-apps/api@2.0.3': {}
++  '@tauri-apps/api@2.2.0': {}
+ 
+   '@tauri-apps/cli-darwin-arm64@2.0.4':
+     optional: true
+@@ -2716,29 +2716,29 @@ snapshots:
+       '@tauri-apps/cli-win32-ia32-msvc': 2.0.4
+       '@tauri-apps/cli-win32-x64-msvc': 2.0.4
+ 
+-  '@tauri-apps/plugin-autostart@2.0.0':
++  '@tauri-apps/plugin-autostart@2.2.0':
+     dependencies:
+-      '@tauri-apps/api': 2.0.3
++      '@tauri-apps/api': 2.2.0
+ 
+-  '@tauri-apps/plugin-clipboard-manager@2.0.0':
++  '@tauri-apps/plugin-clipboard-manager@2.2.3':
+     dependencies:
+-      '@tauri-apps/api': 2.0.3
++      '@tauri-apps/api': 2.2.0
+ 
+-  '@tauri-apps/plugin-dialog@2.0.1':
++  '@tauri-apps/plugin-dialog@2.2.2':
+     dependencies:
+-      '@tauri-apps/api': 2.0.3
++      '@tauri-apps/api': 2.2.0
+ 
+-  '@tauri-apps/plugin-notification@2.0.0':
++  '@tauri-apps/plugin-notification@2.2.3':
+     dependencies:
+-      '@tauri-apps/api': 2.0.3
++      '@tauri-apps/api': 2.2.0
+ 
+-  '@tauri-apps/plugin-shell@2.0.1':
++  '@tauri-apps/plugin-shell@2.2.2':
+     dependencies:
+-      '@tauri-apps/api': 2.0.3
++      '@tauri-apps/api': 2.2.0
+ 
+-  '@tauri-apps/plugin-store@2.1.0':
++  '@tauri-apps/plugin-store@2.2.1':
+     dependencies:
+-      '@tauri-apps/api': 2.0.3
++      '@tauri-apps/api': 2.2.0
+ 
+   '@types/cacheable-request@6.0.3':
+     dependencies:
diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
index 7817d71c6003..ecd596f9bb66 100644
--- a/pkgs/by-name/rq/rquickshare/package.nix
+++ b/pkgs/by-name/rq/rquickshare/package.nix
@@ -9,7 +9,7 @@
   nodejs,
   openssl,
   pkg-config,
-  pnpm_9,
+  pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
   protobuf,
@@ -18,6 +18,10 @@
   webkitgtk_4_1,
   wrapGAppsHook4,
 }:
+let
+  # upstream still uses pnpm 8 though
+  pnpm = pnpm_10;
+in
 rustPlatform.buildRustPackage rec {
   pname = "rquickshare";
   version = "0.11.5";
@@ -31,7 +35,7 @@ rustPlatform.buildRustPackage rec {
 
   patches = [
     ./fix-pnpm-outdated-lockfile.patch
-    ./fix-pnpm-lock-file-tauri-minor-verison-mismatch.patch
+    ./fix-pnpm-lock-file-tauri-minor-version-mismatch.patch
   ];
 
   # from https://github.com/NixOS/nixpkgs/blob/04e40bca2a68d7ca85f1c47f00598abb062a8b12/pkgs/by-name/ca/cargo-tauri/test-app.nix#L23-L26
@@ -47,20 +51,19 @@ rustPlatform.buildRustPackage rec {
       version
       src
       patches
+      pnpm
       ;
-    pnpm = pnpm_9;
     postPatch = "cd ${pnpmRoot}";
-    fetcherVersion = 3;
-    hash = "sha256-ESm7YVVbsfjpgYeNf3aVhJawpWhbeNdo0u7cBzLmEMw=";
+    fetcherVersion = 4;
+    hash = "sha256-uugI9ztwHPYn7WdXfo3XlBxjhVczGnpWvTb3IEMJUqg=";
   };
 
   cargoRoot = "app/main/src-tauri";
   buildAndTestSubdir = cargoRoot;
   cargoPatches = [
-    ./remove-duplicate-versions-of-sys-metrics.patch
     ./remove-code-signing-darwin.patch
   ];
-  cargoHash = "sha256-XfN+/oC3lttDquLfoyJWBaFfdjW/wyODCIiZZksypLM=";
+  cargoHash = "sha256-9LFMWr/TQZ0nolQykrsGR2aqrSWIXoPZRLYO4mjTmpg=";
 
   nativeBuildInputs = [
     cargo-tauri.hook
@@ -68,7 +71,7 @@ rustPlatform.buildRustPackage rec {
     # Setup pnpm
     nodejs
     pnpmConfigHook
-    pnpm_9
+    pnpm
 
     protobuf
   ]
diff --git a/pkgs/by-name/rq/rquickshare/remove-duplicate-versions-of-sys-metrics.patch b/pkgs/by-name/rq/rquickshare/remove-duplicate-versions-of-sys-metrics.patch
deleted file mode 100644
index 2de75e9ca237..000000000000
--- a/pkgs/by-name/rq/rquickshare/remove-duplicate-versions-of-sys-metrics.patch
+++ /dev/null
@@ -1,114 +0,0 @@
-diff --git a/app/legacy/src-tauri/Cargo.lock b/app/legacy/src-tauri/Cargo.lock
-index 14872dc..341fcc8 100644
---- a/app/legacy/src-tauri/Cargo.lock
-+++ b/app/legacy/src-tauri/Cargo.lock
-@@ -4296,7 +4296,7 @@ dependencies = [
-  "rand 0.9.0",
-  "serde",
-  "sha2",
-- "sys_metrics 0.2.7 (git+https://github.com/Martichou/sys_metrics)",
-+ "sys_metrics",
-  "tokio",
-  "tokio-util",
-  "tracing-subscriber",
-@@ -4316,7 +4316,7 @@ dependencies = [
-  "rqs_lib",
-  "serde",
-  "serde_json",
-- "sys_metrics 0.2.7 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "sys_metrics",
-  "tauri",
-  "tauri-build",
-  "tauri-plugin-autostart",
-@@ -4920,21 +4920,6 @@ dependencies = [
-  "libc",
- ]
- 
--[[package]]
--name = "sys_metrics"
--version = "0.2.7"
--source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "c9b266b80f59f86e2e1e0a4938e316e32c3730d94a749f236305152279f77484"
--dependencies = [
-- "core-foundation-sys",
-- "glob",
-- "io-kit-sys",
-- "lazy_static",
-- "libc",
-- "mach",
-- "serde",
--]
--
- [[package]]
- name = "sys_metrics"
- version = "0.2.7"
-diff --git a/app/legacy/src-tauri/Cargo.toml b/app/legacy/src-tauri/Cargo.toml
-index fb735b2..cfd1349 100644
---- a/app/legacy/src-tauri/Cargo.toml
-+++ b/app/legacy/src-tauri/Cargo.toml
-@@ -20,7 +20,7 @@ notify-rust = "4.10"
- rqs_lib = { path = "../../../core_lib", features = ["experimental"] }
- serde = { version = "1.0", features = ["derive"] }
- serde_json = "1.0"
--sys_metrics = "0.2"
-+sys_metrics = { git = "https://github.com/Martichou/sys_metrics" }
- tauri = { version = "1.8", features = ["api-all", "reqwest-native-tls-vendored", "devtools", "system-tray"] }
- tauri-plugin-autostart = { git = "https://github.com/tauri-apps/plugins-workspace", branch = "v1" }
- tauri-plugin-single-instance = { git = "https://github.com/tauri-apps/plugins-workspace", branch = "v1" }
-diff --git a/app/main/src-tauri/Cargo.lock b/app/main/src-tauri/Cargo.lock
-index 5580ef5..4327d4c 100644
---- a/app/main/src-tauri/Cargo.lock
-+++ b/app/main/src-tauri/Cargo.lock
-@@ -4247,7 +4247,7 @@ dependencies = [
-  "rand 0.9.0",
-  "serde",
-  "sha2",
-- "sys_metrics 0.2.7 (git+https://github.com/Martichou/sys_metrics)",
-+ "sys_metrics",
-  "tokio",
-  "tokio-util",
-  "tracing-subscriber",
-@@ -4267,7 +4267,7 @@ dependencies = [
-  "rqs_lib",
-  "serde",
-  "serde_json",
-- "sys_metrics 0.2.7 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "sys_metrics",
-  "tauri",
-  "tauri-build",
-  "tauri-plugin-autostart",
-@@ -4932,21 +4932,6 @@ dependencies = [
-  "syn 2.0.95",
- ]
- 
--[[package]]
--name = "sys_metrics"
--version = "0.2.7"
--source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "c9b266b80f59f86e2e1e0a4938e316e32c3730d94a749f236305152279f77484"
--dependencies = [
-- "core-foundation-sys",
-- "glob",
-- "io-kit-sys",
-- "lazy_static",
-- "libc",
-- "mach",
-- "serde",
--]
--
- [[package]]
- name = "sys_metrics"
- version = "0.2.7"
-diff --git a/app/main/src-tauri/Cargo.toml b/app/main/src-tauri/Cargo.toml
-index 8864112..7707922 100644
---- a/app/main/src-tauri/Cargo.toml
-+++ b/app/main/src-tauri/Cargo.toml
-@@ -20,7 +20,7 @@ notify-rust = "4.10"
- rqs_lib = { path = "../../../core_lib", features = ["experimental"] }
- serde = { version = "1.0", features = ["derive"] }
- serde_json = "1.0"
--sys_metrics = "0.2"
-+sys_metrics = { git = "https://github.com/Martichou/sys_metrics" }
- tauri = { version = "2.2", features = [ "devtools", "tray-icon", "native-tls-vendored", "image-png"] }
- tauri-plugin-autostart = "2.2"
- tauri-plugin-process = "2.2"
