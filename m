From: "Aleph Casara" <70831534+AlephCasara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] deepseek-harness: fix nixpkgs CI evaluation
Date: Thu, 13 Aug 2026 23:07:22 +0000
Message-ID: <552467.patch.df8954b18428@nixpkgs.nixlore.dev>
In-Reply-To: <552467@nixpkgs.nixlore.dev>
References: <552467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552467/commits/df8954b1842869219fb35bb708b1e9bec20b10dd
X-GitHub-Login: AlephCasara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deepseek-harness/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
index 18d4135ddcb2..7e8a1e46754d 100644
--- a/pkgs/by-name/de/deepseek-harness/package.nix
+++ b/pkgs/by-name/de/deepseek-harness/package.nix
@@ -6,7 +6,7 @@
   node-gyp,
   nodejs_24,
   nodejs-slim_24,
-  pkgsMusl,
+  pkgsStatic,
   pnpmConfigHook,
   pnpm_11,
   python3,
@@ -28,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "deepseek-harness";
   version = "0.1.0-rc.5";
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchFromGitHub {
@@ -60,10 +61,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteInPlace native/landlock-run/scripts/build.ts \
-      --replace-fail \
-        "'musl-gcc'" \
-        "'${lib.getExe pkgsMusl.stdenv.cc}'"
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace native/landlock-run/scripts/build.ts \
+        --replace-fail \
+          "'musl-gcc'" \
+          "'${lib.getExe pkgsStatic.stdenv.cc}'"
+    ''}
 
     # Keep virtual CSS module IDs relative so Rolldown does not embed the build root.
     substituteInPlace packages/client/tsdown.client.ts \
