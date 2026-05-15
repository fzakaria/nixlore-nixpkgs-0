From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highlight: backport crash fix
Date: Fri, 15 May 2026 09:27:35 +0000
Message-ID: <520376.patch.3b55193837d3@nixpkgs.nixlore.dev>
In-Reply-To: <520376@nixpkgs.nixlore.dev>
References: <520376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520376/commits/3b55193837d3a7c817fe873a65ea34f6057d04ee
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused my public-inbox-httpd to crash when highlighting a shell
script.

Link: https://gitlab.com/saalen/highlight/-/work_items/261
---
 pkgs/tools/text/highlight/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/text/highlight/default.nix b/pkgs/tools/text/highlight/default.nix
index 8ced4e84e293..58275bedc214 100644
--- a/pkgs/tools/text/highlight/default.nix
+++ b/pkgs/tools/text/highlight/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   getopt,
   lua,
   boost,
@@ -24,6 +25,14 @@ let
       hash = "sha256-QYW6kj5cp+TVLXwj7kxbgj0kpN0n5qXYU3xZ5UW66vc=";
     };
 
+    patches = [
+      (fetchpatch {
+        name = "shellscript-crash-fix.patch";
+        url = "https://gitlab.com/saalen/highlight/-/commit/2c0e95290fe7ca26185851f38ac205d81e4b7015.patch";
+        hash = "sha256-aan2s7wKzBO/QbK+Q+Zq1RiyFORJjEYDcscjCAxMJg8=";
+      })
+    ];
+
     enableParallelBuilding = true;
 
     nativeBuildInputs = [
