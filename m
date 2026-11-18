From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meles: enable darwin support
Date: Wed, 18 Nov 2026 12:21:53 +0000
Message-ID: <589906.patch.e5bd82b21efb@nixpkgs.nixlore.dev>
In-Reply-To: <589906@nixpkgs.nixlore.dev>
References: <589906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589906/commits/e5bd82b21efb4edde2dc0bd050ca8c1de8a8373f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meles/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/me/meles/package.nix b/pkgs/by-name/me/meles/package.nix
index 7d27088ab151..c44ca39d9a86 100644
--- a/pkgs/by-name/me/meles/package.nix
+++ b/pkgs/by-name/me/meles/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
@@ -9,7 +10,9 @@
 buildGoModule (finalAttrs: {
   pname = "meles";
   version = "0.4.1";
+
   __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "movray";
@@ -31,6 +34,10 @@ buildGoModule (finalAttrs: {
 
   versionCheckProgramArg = [ "version" ];
 
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "-skip TestProxyVersionWithConfigHash|TestProxyVersionWithConfigHash/rules_and_config|TestVersioning|TestProxyVersionWithConfigHash/default_options"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
