From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backrest: 1.14.1 -> 1.15.0
Date: Thu, 10 Dec 2026 09:14:57 +0000
Message-ID: <600245.patch.77e6741a6350@nixpkgs.nixlore.dev>
In-Reply-To: <600245@nixpkgs.nixlore.dev>
References: <600245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600245/commits/77e6741a6350432b15c4866157b5b3c6c017ed6a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ba/backrest/inlang-plugins.json |  8 ++++----
 pkgs/by-name/ba/backrest/package.nix         | 17 ++++-------------
 2 files changed, 8 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ba/backrest/inlang-plugins.json b/pkgs/by-name/ba/backrest/inlang-plugins.json
index dca8065f7b93..c53cf24fd1dc 100644
--- a/pkgs/by-name/ba/backrest/inlang-plugins.json
+++ b/pkgs/by-name/ba/backrest/inlang-plugins.json
@@ -1,10 +1,10 @@
 {
   "https://cdn.jsdelivr.net/npm/@inlang/plugin-message-format@4/dist/index.js": {
-    "url": "https://cdn.jsdelivr.net/npm/@inlang/plugin-message-format@4.4.0/dist/index.js",
-    "hash": "sha256-lIZViAHAjrsBgiPFHCBEtsPCP8KowOeJSleIKzT+tso="
+    "url": "https://cdn.jsdelivr.net/npm/@inlang/plugin-message-format@4.6.4/dist/index.js",
+    "hash": "sha256-4HWYlGjFzgggrAAwBEpkWjyXmYc0ixZXuK9tcWtq1wQ="
   },
   "https://cdn.jsdelivr.net/npm/@inlang/plugin-m-function-matcher@2/dist/index.js": {
-    "url": "https://cdn.jsdelivr.net/npm/@inlang/plugin-m-function-matcher@2.2.9/dist/index.js",
-    "hash": "sha256-hYYvYwV5O1a/2a/lNosJbmP7Kuqzi3eZwFFRe+NJnAs="
+    "url": "https://cdn.jsdelivr.net/npm/@inlang/plugin-m-function-matcher@2.4.6/dist/index.js",
+    "hash": "sha256-DBW+f48mfmRbyC0vgc0Dce+r0pCMtaBBQNpjRfBqLWU="
   }
 }
diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
index 3769f03ead7a..63b6f4ec9a2e 100644
--- a/pkgs/by-name/ba/backrest/package.nix
+++ b/pkgs/by-name/ba/backrest/package.nix
@@ -22,13 +22,13 @@ let
   pnpm = pnpm_11;
 
   pname = "backrest";
-  version = "1.14.1";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "garethgeorge";
     repo = "backrest";
     tag = "v${version}";
-    hash = "sha256-RxjPjvnKy8UM1OXRklJF/HSZ6FMiHWYQBsZ6owMJMF0=";
+    hash = "sha256-mbsxmUSVARMHBOpOXXQpDbpvNUBks7+VluPY3XnDIWQ=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -62,7 +62,7 @@ let
       inherit pnpm;
       sourceRoot = "${finalAttrs.src.name}/webui";
       fetcherVersion = 4;
-      hash = "sha256-y6NYFPepibiTuvPMwyc5cN3TwAc2W7RtPbCmzWDozNQ=";
+      hash = "sha256-ml6IRGtsXWczExOj8n/J1G44a3X0LbUpOptZkS9jtrg=";
     };
 
     postPatch = ''
@@ -98,15 +98,6 @@ buildGoModule (finalAttrs: {
 
   __structuredAttrs = true;
 
-  patches = [
-    # https://github.com/garethgeorge/backrest/pull/1293
-    ./0001-fix-rm-deprecated-import-github.com-ncruces-go-sqlit.patch
-    # https://github.com/garethgeorge/backrest/pull/1294
-    ./0002-fix-exit-after-printing-version.patch
-    # https://github.com/garethgeorge/backrest/pull/1295
-    ./0003-fix-quit-tray-on-graceful-shutdown.patch
-  ];
-
   postPatch = ''
     sed -i -e \
       '/func installRestic(targetPath string) error {/a\
@@ -115,7 +106,7 @@ buildGoModule (finalAttrs: {
   '';
 
   proxyVendor = true;
-  vendorHash = "sha256-yadRulgtcDPthWLeTydcMol/vwriflKvDu7zgoehZCM=";
+  vendorHash = "sha256-b87O6sTBDBvIazF25C6hC+3JAwUOlrWDntk4AYtmZp8=";
 
   subPackages = [ "cmd/backrest" ];
 
