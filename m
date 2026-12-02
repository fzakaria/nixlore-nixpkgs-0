From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] wahay: unbreak on darwin
Date: Wed, 02 Dec 2026 06:49:19 +0000
Message-ID: <596451.patch.18be5bc59bf2@nixpkgs.nixlore.dev>
In-Reply-To: <596451@nixpkgs.nixlore.dev>
References: <596451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596451/commits/18be5bc59bf23801d267b5939c72d4d246d24d80
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/wa/wahay/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wahay/package.nix b/pkgs/by-name/wa/wahay/package.nix
index 998353b16442..2e84be2ff44c 100644
--- a/pkgs/by-name/wa/wahay/package.nix
+++ b/pkgs/by-name/wa/wahay/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   fetchFromGitHub,
   gnumake,
@@ -21,6 +20,8 @@ buildGoModule (finalAttrs: {
 
   __structuredAttrs = true;
 
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "digitalautonomy";
     repo = "wahay";
@@ -61,6 +62,14 @@ buildGoModule (finalAttrs: {
     runHook postBuild
   '';
 
+  preCheck = ''
+    substituteInPlace hosting/{certificate,servers,service}_test.go \
+      --replace-fail /tmp/wahay "$TMPDIR/wahay"
+    # Matches upstream regex: `^mkdir [/\\]tmp[/\\]wahay[/\\]...`
+    substituteInPlace hosting/service_test.go \
+      --replace-fail '[/\\]tmp[/\\]wahay' "$TMPDIR/wahay"
+  '';
+
   checkPhase = ''
     runHook preCheck
     make test
@@ -90,7 +99,6 @@ buildGoModule (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Decentralized encrypted conference call application";
     homepage = "https://wahay.org/";
     license = lib.licenses.gpl3Plus;
