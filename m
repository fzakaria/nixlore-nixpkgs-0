From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spidermonkey: add missing runtime inputs to update script
Date: Tue, 28 Jul 2026 20:46:35 +0000
Message-ID: <546821.patch.0c8e548e9e08@nixpkgs.nixlore.dev>
In-Reply-To: <546821@nixpkgs.nixlore.dev>
References: <546821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546821/commits/0c8e548e9e084ca3218f8cf97050671c3375940a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we forgot the ambient environment leaked into these >.>

https://nixpkgs-update-logs.nix-community.org/spidermonkey_140/2026-07-27.log
---
 pkgs/development/interpreters/spidermonkey/update.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/interpreters/spidermonkey/update.nix b/pkgs/development/interpreters/spidermonkey/update.nix
index cdf315a0b8fb..c97da8e1ade4 100644
--- a/pkgs/development/interpreters/spidermonkey/update.nix
+++ b/pkgs/development/interpreters/spidermonkey/update.nix
@@ -1,6 +1,11 @@
 {
   writeShellApplication,
   common-updater-scripts,
+  coreutils,
+  curl,
+  gnugrep,
+  gnupg,
+  gnused,
   xidel,
   baseUrl ? "https://archive.mozilla.org/pub/firefox/releases/",
   version ? "",
@@ -9,6 +14,11 @@ writeShellApplication {
   name = "update-spidermonkey_${version}";
   runtimeInputs = [
     common-updater-scripts
+    coreutils
+    curl
+    gnugrep
+    gnupg
+    gnused
     xidel
   ];
 
