From: "Pradyuman Vig" <me@pmn.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notion-app: 4.24.0 -> 7.24.0
Date: Mon, 06 Jul 2026 03:20:50 +0000
Message-ID: <538853.patch.507974e1084d@nixpkgs.nixlore.dev>
In-Reply-To: <538853@nixpkgs.nixlore.dev>
References: <538853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538853/commits/507974e1084da073bb4078c4757a4f84ae46cf59
X-GitHub-Login: pradyuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notion-app/info.json         | 12 ------------
 pkgs/by-name/no/notion-app/package.nix       |  7 +++++--
 pkgs/by-name/no/notion-app/sources.json      | 12 ++++++++++++
 pkgs/by-name/no/notion-app/update/update.mjs |  2 +-
 4 files changed, 18 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/by-name/no/notion-app/info.json
 create mode 100644 pkgs/by-name/no/notion-app/sources.json

diff --git a/pkgs/by-name/no/notion-app/info.json b/pkgs/by-name/no/notion-app/info.json
deleted file mode 100644
index 4d756a41cfb4..000000000000
--- a/pkgs/by-name/no/notion-app/info.json
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  "x86_64-darwin": {
-    "version": "4.24.0",
-    "url": "https://desktop-release.notion-static.com/Notion-4.24.0.zip",
-    "hash": "sha512-E/DXvtRD3HFNsliQqFpLG4xoAJIcqWX3xkLNTDMxy8bssc5V9/dN2K3AGLnN8HUj9+FwWySNCJhFPDqzf/nyTQ=="
-  },
-  "aarch64-darwin": {
-    "version": "4.24.0",
-    "url": "https://desktop-release.notion-static.com/Notion-arm64-4.24.0.zip",
-    "hash": "sha512-b0zeG0dBPxMigOb+1o8riB3i9HbKdJ+oZYY02MILpIg70uUttq5f4j5ekZ8d5xwkIHGF9wqhqUddRdyb+qXxtw=="
-  }
-}
diff --git a/pkgs/by-name/no/notion-app/package.nix b/pkgs/by-name/no/notion-app/package.nix
index 05f9d46c7683..e99f9bb0fa1e 100644
--- a/pkgs/by-name/no/notion-app/package.nix
+++ b/pkgs/by-name/no/notion-app/package.nix
@@ -6,7 +6,7 @@
 }:
 let
   info =
-    (lib.importJSON ./info.json)."${stdenvNoCC.hostPlatform.parsed.cpu.name}-darwin"
+    (lib.importJSON ./sources.json)."${stdenvNoCC.hostPlatform.parsed.cpu.name}-darwin"
       or (throw "Unsupported CPU architecture: ${stdenvNoCC.hostPlatform.parsed.cpu.name}");
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -32,7 +32,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "App to write, plan, collaborate, and get organised";
     homepage = "https://www.notion.so/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    maintainers = with lib.maintainers; [
+      xiaoxiangmoe
+      pradyuman
+    ];
     platforms = [
       "x86_64-darwin"
       "aarch64-darwin"
diff --git a/pkgs/by-name/no/notion-app/sources.json b/pkgs/by-name/no/notion-app/sources.json
new file mode 100644
index 000000000000..9269ee50a86b
--- /dev/null
+++ b/pkgs/by-name/no/notion-app/sources.json
@@ -0,0 +1,12 @@
+{
+  "x86_64-darwin": {
+    "version": "7.24.0",
+    "url": "https://desktop-release.notion-static.com/Notion-7.24.0.zip",
+    "hash": "sha512-3X7E6ZSEJMrArof7p/OgqUk4i3cewF0zMTPVhkhSgNVzOqHt9kvthGIpKUN6M/u0xdYAkRQgSWHkJ/RoA5Q6Hw=="
+  },
+  "aarch64-darwin": {
+    "version": "7.24.0",
+    "url": "https://desktop-release.notion-static.com/Notion-arm64-7.24.0.zip",
+    "hash": "sha512-tQVL3z0SOMOeGaqYr4Gq1tULj/kKy4qmmsJN3uwCwDXkmenzLGCWiEmWmkK52T2xW8mMrbSBAAZGNDi0qQw5yA=="
+  }
+}
diff --git a/pkgs/by-name/no/notion-app/update/update.mjs b/pkgs/by-name/no/notion-app/update/update.mjs
index d17e5d38bf9e..a4d56e8ff3d8 100755
--- a/pkgs/by-name/no/notion-app/update/update.mjs
+++ b/pkgs/by-name/no/notion-app/update/update.mjs
@@ -57,7 +57,7 @@ async function getInfo(liveCheckFile) {
 }
 
 async function main() {
-  const filePath = path.join(__dirname, "../info.json");
+  const filePath = path.join(__dirname, "../sources.json");
   /** @type {InfoMap} */
   const oldInfo = JSON.parse(
     await fsPromises.readFile(filePath, { encoding: "utf-8" })
