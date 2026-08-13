From: "Aleph Casara" <aurus2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] deepseek-harness: use unstable version
Date: Thu, 13 Aug 2026 23:07:25 +0000
Message-ID: <552467.patch.45c914d511fd@nixpkgs.nixlore.dev>
In-Reply-To: <552467@nixpkgs.nixlore.dev>
References: <552467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552467/commits/45c914d511fd65b09f67d93d7d7bd63800a48ec5
X-GitHub-Login: AlephCasara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deepseek-harness/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
index d4ba86413e9e..2b217e3816de 100644
--- a/pkgs/by-name/de/deepseek-harness/package.nix
+++ b/pkgs/by-name/de/deepseek-harness/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "deepseek-harness";
 
   # rc.5 is pinned because rc.6 was published without matching public source and lockfile.
-  version = "0.1.0-rc.5";
+  version = "0-unstable-2026-08-13";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -378,6 +378,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   versionCheckProgramArg = "--version";
 
+  preVersionCheck = ''
+    export version=0.1.0-rc.5
+  '';
+
   postInstallCheck = ''
     app="$out/lib/node_modules/@deepseek-ai/dsh"
 
