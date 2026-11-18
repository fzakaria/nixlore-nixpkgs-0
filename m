From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kirocrew: 0.11.2 -> 0.12.2
Date: Wed, 18 Nov 2026 21:24:23 +0000
Message-ID: <590077.patch.087e6ce3d16d@nixpkgs.nixlore.dev>
In-Reply-To: <590077@nixpkgs.nixlore.dev>
References: <590077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590077/commits/087e6ce3d16de77897b124c63b454ffbe79cdf8f
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires a new dependency, so automatic updates were failing.
---
 pkgs/by-name/ki/kirocrew/frontend.nix | 2 +-
 pkgs/by-name/ki/kirocrew/package.nix  | 9 ++++++---
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kirocrew/frontend.nix b/pkgs/by-name/ki/kirocrew/frontend.nix
index a2aaee0725dd..251b98ac7a51 100644
--- a/pkgs/by-name/ki/kirocrew/frontend.nix
+++ b/pkgs/by-name/ki/kirocrew/frontend.nix
@@ -13,7 +13,7 @@ buildNpmPackage (finalAttrs: {
 
   nodejs = nodejs_22;
 
-  npmDepsHash = "sha256-gcG8pYQnBied9VR6ChCndli/F1iAcnWyhZu9Pu9QMI4=";
+  npmDepsHash = "sha256-rWq+CFxnx58NSapnfiohmmJmcVMVVmk58S6ifXb9goY=";
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
index a53772fd058d..12851b56602c 100644
--- a/pkgs/by-name/ki/kirocrew/package.nix
+++ b/pkgs/by-name/ki/kirocrew/package.nix
@@ -10,13 +10,13 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "kirocrew";
-  version = "0.11.2";
+  version = "0.12.2";
 
   src = fetchFromGitHub {
     owner = "kirodotdev";
     repo = "KiroCrew";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lNvpPz+oWsCfxBX3b/nGcGlYsSbYiGB5KrgRr2k5Jgs=";
+    hash = "sha256-r582DkzVUZC8xl6zT5kB7FKYk25CV35wMkKeEmnjJOk=";
   };
 
   pyproject = true;
@@ -29,6 +29,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     with python3.pkgs;
     [
       aiohttp
+      httpx
       yarl
       multidict
       slack-sdk
@@ -58,7 +59,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       truststore
     ]
-    ++ qrcode.optional-dependencies.pil;
+    ++ qrcode.optional-dependencies.pil
+    ++ httpx.optional-dependencies.http2;
 
   # We do not need pysqlite3-binary, because the stdlib sqlite3 works because FTS5 is enabled unconditionally.
   # rjieba is not in nixpkgs. kirocrew imports it lazily and, when it is missing,
@@ -106,6 +108,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   passthru = {
     frontend = callPackage ./frontend.nix { kirocrew = finalAttrs.finalPackage; };
     optional-dependencies = with python3.pkgs; {
+      bedrock = [ boto3 ];
       voice = [
         boto3
         # amazon-transcribe not yet available in nixpkgs
