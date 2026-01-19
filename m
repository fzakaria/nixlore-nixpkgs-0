From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] upsies: allow overriding 'runtimeDeps'
Date: Mon, 19 Jan 2026 11:57:07 +0000
Message-ID: <481613.patch.d890b78da778@nixpkgs.nixlore.dev>
In-Reply-To: <481613@nixpkgs.nixlore.dev>
References: <481613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481613/commits/d890b78da778b73e0df8bfb81f3e3b1126cce92f
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upsies/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/up/upsies/package.nix b/pkgs/by-name/up/upsies/package.nix
index 7deb4ca9ccd8..e210cc4253db 100644
--- a/pkgs/by-name/up/upsies/package.nix
+++ b/pkgs/by-name/up/upsies/package.nix
@@ -71,7 +71,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       pytestCheckHook
       trustme
     ]
-    ++ runtimeDeps;
+    ++ finalAttrs.passthru.runtimeDeps;
 
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # Fail during object comparisons on Darwin
@@ -110,11 +110,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "--suffix"
     "PATH"
     ":"
-    (lib.makeBinPath runtimeDeps)
+    (lib.makeBinPath finalAttrs.passthru.runtimeDeps)
   ];
 
   __darwinAllowLocalNetworking = true;
 
+  passthru = {
+    inherit runtimeDeps;
+  };
+
   meta = {
     description = "Toolkit for collecting, generating, normalizing and sharing video metadata";
     homepage = "https://upsies.readthedocs.io/";
