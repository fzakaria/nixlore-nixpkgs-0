From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: use official Gradle wrapper
Date: Sat, 29 Nov 2025 05:20:58 +0000
Message-ID: <449037.c3591007288@nixpkgs.nixlore.dev>
In-Reply-To: <449037@nixpkgs.nixlore.dev>
References: <449037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449037#issuecomment-3591007288
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verdict is in, and I didn't see any differences in the failures between removing the default -Xmx and -Xms settings and not. Here's the difference in the nixpkgs-review report. `-` was with removing the settings; `+` was with not. The only difference was gscan2pdf, which is an unrelated flaky test.
```diff
--- report.md   2025-11-28 21:15:14.764211464 -0800
+++ /home/numinit/.cache/nixpkgs-review/rev-96d3d26c35b3fa8cd8379bf558ac55ff3259eee8/report.md  2025-11-28 18:57:04.242467803 -0800
@@ -3,13 +3,15 @@
 Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
 
 Command: `nixpkgs-review`
-Commit: `854896da9522e722deda865e66edf96452a46e91`
+Commit: `96d3d26c35b3fa8cd8379bf558ac55ff3259eee8`
 
 ---
 ### `x86_64-linux`
 <details>
-  <summary>:x: 16 packages failed to build:</summary>
+  <summary>:x: 18 packages failed to build:</summary>
   <ul>
+    <li>gscan2pdf</li>
+    <li>gscan2pdf.man</li>
     <li>jextract-21</li>
     <li>lomiri.lomiri-docviewer-app</li>
     <li>modrinth-app</li>
@@ -29,7 +31,7 @@
   </ul>
 </details>
 <details>
-  <summary>:white_check_mark: 118 packages built:</summary>
+  <summary>:white_check_mark: 116 packages built:</summary>
   <ul>
     <li>alda</li>
     <li>apkeditor</li>
@@ -82,8 +84,6 @@
     <li>gradle_9</li>
     <li>gradle_9-unwrapped</li>
     <li>greenfoot</li>
-    <li>gscan2pdf</li>
-    <li>gscan2pdf.man</li>
     <li>hmcl</li>
     <li>jabref</li>
     <li>jadx</li>
```
So we'll go with **Closest to upstream: default JAVA_HOME but allow overrides, no structural modifications to Gradle wrapper (so no deleting the -Xms -Xmx options).**
