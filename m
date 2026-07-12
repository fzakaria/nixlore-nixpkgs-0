From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mermaid-cli: 11.12.0 -> 11.16.0
Date: Sun, 12 Jul 2026 20:36:52 +0000
Message-ID: <541190.patch.cbbbe1d20190@nixpkgs.nixlore.dev>
In-Reply-To: <541190@nixpkgs.nixlore.dev>
References: <541190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541190/commits/cbbbe1d201904f91021640c105cdc6e33d37d633
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mermaid-cli/package.nix       |  6 +++---
 .../remove-puppeteer-from-dev-deps.patch      | 19 +++++++------------
 2 files changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/me/mermaid-cli/package.nix b/pkgs/by-name/me/mermaid-cli/package.nix
index b1f24fc59e28..a8300fcdf519 100644
--- a/pkgs/by-name/me/mermaid-cli/package.nix
+++ b/pkgs/by-name/me/mermaid-cli/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
 }:
 let
-  version = "11.12.0";
+  version = "11.16.0";
 in
 buildNpmPackage {
   pname = "mermaid-cli";
@@ -17,14 +17,14 @@ buildNpmPackage {
     owner = "mermaid-js";
     repo = "mermaid-cli";
     rev = version;
-    hash = "sha256-OpYq0nOYCGTorzDxybsEjJmhL646wMBbQw3eHVxTuqU=";
+    hash = "sha256-jK87Ffsv9qeh0UPJaLTuIJYbnR9HVqjm7hWrwUaP5zA=";
   };
 
   patches = [
     ./remove-puppeteer-from-dev-deps.patch # https://github.com/mermaid-js/mermaid-cli/issues/830
   ];
 
-  npmDepsHash = "sha256-Ex+tEm13feR/Vru0CHlvM3xS5wgGlYyqANeIquvRHwM=";
+  npmDepsHash = "sha256-sOEDz8ZT2zF+TH+ZJhb+LSyyUF1HWVVLzCqtYtg7A0E=";
 
   env = {
     PUPPETEER_SKIP_DOWNLOAD = true;
diff --git a/pkgs/by-name/me/mermaid-cli/remove-puppeteer-from-dev-deps.patch b/pkgs/by-name/me/mermaid-cli/remove-puppeteer-from-dev-deps.patch
index 7c58948b97f6..1f9bbba9ba85 100644
--- a/pkgs/by-name/me/mermaid-cli/remove-puppeteer-from-dev-deps.patch
+++ b/pkgs/by-name/me/mermaid-cli/remove-puppeteer-from-dev-deps.patch
@@ -1,16 +1,11 @@
-Subject: [PATCH] remove pupperteer from dev dependencies
+Subject: [PATCH] remove puppeteer from dev dependencies
 ---
 Index: package.json
-<+>UTF-8
 ===================================================================
 diff --git a/package.json b/package.json
---- a/package.json	(revision fa593dc39619f44b57a922927a66346248f31d7d)
-+++ b/package.json	(date 1736721981718)
-@@ -45,7 +45,6 @@
-     "@tsconfig/node18": "^18.2.4",
-     "@types/node": "~18.19.31",
-     "jest": "^30.0.5",
--    "puppeteer": "^23.1.1",
-     "standard": "^17.0.0",
-     "typescript": "^5.0.1-rc",
-     "vite": "^6.0.2",
+--- a/package.json
++++ b/package.json
+@@ -47,3 +47,2 @@
+     "prettier": "^3.8.3",
+-    "puppeteer": "^25.0.0",
+     "typescript": "^6.0.3",
