From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] electron-source: add override to use yarn-berry 4.18.1
Date: Sun, 01 Nov 2026 02:14:28 +0000
Message-ID: <581617.patch.781c7bbdbdcd@nixpkgs.nixlore.dev>
In-Reply-To: <581617@nixpkgs.nixlore.dev>
References: <581617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581617/commits/781c7bbdbdcd077f1a7b31dd82d0488230bb282b
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use yarn version 4.18+, required since electron 45 with typscript 7
Fixes build error:
```
ENOENT: no such file or directory, lstat '/node_modules/typescript/lib/_tsc.js
```
---
 pkgs/development/tools/electron/common.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 515b32d68d6d..74f0a3b24b01 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -10,6 +10,7 @@
   nodejs,
   npmHooks,
   yarn-berry_4,
+  fetchFromGitHub,
   unzip,
   writers,
 
@@ -24,7 +25,17 @@
 
 let
   gclientDeps = gclient2nix.importGclientDeps info.deps;
-  yarn-berry = yarn-berry_4;
+  # Use yarn version 4.18+, required since electron 45 with typscript 7
+  # Fixes build error: ENOENT: no such file or directory, lstat '/node_modules/typescript/lib/_tsc.js
+  yarn-berry = yarn-berry_4.overrideAttrs (_: {
+    version = "4.18.1";
+    src = fetchFromGitHub {
+      owner = "yarnpkg";
+      repo = "berry";
+      tag = "@yarnpkg/cli/4.18.1";
+      hash = "sha256-4qbW3T3kUJzsgc1Lp2g/O3fORhAlyaPoXusEj0FWyk0=";
+    };
+  });
   upstream-info = info.chromium // {
     inherit gclientDeps;
   };
