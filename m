From: "nanoyaki" <hanakretzer@nanoyaki.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pkgs/shoko: fix to only use stable versions
Date: Sun, 04 Jan 2026 18:33:06 +0000
Message-ID: <476922.patch.fd5ebb1a45d3@nixpkgs.nixlore.dev>
In-Reply-To: <476922@nixpkgs.nixlore.dev>
References: <476922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476922/commits/fd5ebb1a45d3e6172508caa5333ad08fbfed2d1f
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shoko/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shoko/package.nix b/pkgs/by-name/sh/shoko/package.nix
index 1d9527d3f1d4..8de64de5b0cb 100644
--- a/pkgs/by-name/sh/shoko/package.nix
+++ b/pkgs/by-name/sh/shoko/package.nix
@@ -9,6 +9,7 @@
   rhash,
   nix-update-script,
 }:
+
 buildDotnetModule (finalAttrs: {
   pname = "shoko";
   version = "5.1.0";
@@ -38,7 +39,13 @@ buildDotnetModule (finalAttrs: {
   runtimeDeps = [ rhash ];
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        ''v([0-9]+\.[0-9]+\.[0-9]+).*''
+      ];
+    };
+
     tests.shoko = nixosTests.shoko;
   };
 
