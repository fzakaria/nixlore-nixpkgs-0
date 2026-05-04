From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] darwin.libresolv: 91 -> 93
Date: Mon, 04 May 2026 09:23:11 +0000
Message-ID: <516396.patch.dccdc3df2d55@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/dccdc3df2d55a4d07baeac87ad41f4df5be0cb95
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/libresolv/compare/libresolv-91...libresolv-93
---
 pkgs/os-specific/darwin/by-name/li/libresolv/meson.build.in | 2 ++
 pkgs/os-specific/darwin/by-name/li/libresolv/package.nix    | 2 +-
 pkgs/os-specific/darwin/sourceRelease/versions.json         | 4 ++--
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/li/libresolv/meson.build.in b/pkgs/os-specific/darwin/by-name/li/libresolv/meson.build.in
index 1a940f314558..6eaf1b7b976b 100644
--- a/pkgs/os-specific/darwin/by-name/li/libresolv/meson.build.in
+++ b/pkgs/os-specific/darwin/by-name/li/libresolv/meson.build.in
@@ -14,12 +14,14 @@ add_project_arguments(
 
 # Dependencies
 cc = meson.get_compiler('c')
+thread_dep = dependency('threads')
 
 
 # Libraries
 libresolv = library(
     'resolv',
     darwin_versions : '1',
+    dependencies : [ thread_dep ],
     install : true,
     sources : [
         'base64.c',
diff --git a/pkgs/os-specific/darwin/by-name/li/libresolv/package.nix b/pkgs/os-specific/darwin/by-name/li/libresolv/package.nix
index 484c2c966580..6e8cf1f8e394 100644
--- a/pkgs/os-specific/darwin/by-name/li/libresolv/package.nix
+++ b/pkgs/os-specific/darwin/by-name/li/libresolv/package.nix
@@ -45,7 +45,7 @@ mkAppleDerivation {
       --replace-fail '<md5.h>' '<CommonCrypto/CommonDigest.h>'
   '';
 
-  xcodeHash = "sha256-Q5jHee9rxge6HJtf9/sFK15FsS02GQmx7L0BBDiyGIs=";
+  xcodeHash = "sha256-pQ1eFMPnSy8M3pfvv+sPyale9xDlVCMif0EWO8PO7zg=";
 
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include -I${configd}/dnsinfo -I${Libinfo}/lookup.subproj -I${Libnotify}";
 
diff --git a/pkgs/os-specific/darwin/sourceRelease/versions.json b/pkgs/os-specific/darwin/sourceRelease/versions.json
index 3b021e6e965d..a18c1e83eb90 100644
--- a/pkgs/os-specific/darwin/sourceRelease/versions.json
+++ b/pkgs/os-specific/darwin/sourceRelease/versions.json
@@ -216,8 +216,8 @@
     "version": "539.80.3"
   },
   "libresolv": {
-    "hash": "sha256-GtPVlL1mD58um5hOFd3HQKQ7pqutBe9jZKgQw8pOkPE=",
-    "version": "91"
+    "hash": "sha256-SDdF7foz8DFUXmXEznwusNMkXFHrPkdLWQM8xfxb0gc=",
+    "version": "93"
   },
   "libutil": {
     "hash": "sha256-tUsl22Z0HUVSkSoohFXkhicNFCW+RARvpTS0q6yaQFk=",
