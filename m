From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uppy-companion: unbreak on darwin
Date: Fri, 04 Dec 2026 05:13:57 +0000
Message-ID: <597341.patch.03028e089f51@nixpkgs.nixlore.dev>
In-Reply-To: <597341@nixpkgs.nixlore.dev>
References: <597341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597341/commits/03028e089f518736c791d8b3f54d1e8dbe59c53a
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/up/uppy-companion/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/uppy-companion/package.nix b/pkgs/by-name/up/uppy-companion/package.nix
index c9935fbebb75..1665a0fcfcc2 100644
--- a/pkgs/by-name/up/uppy-companion/package.nix
+++ b/pkgs/by-name/up/uppy-companion/package.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-MQTaNbeJuvWDtRajJQYRtuxiMrLGKtlasyB6sKeOIgs=";
   };
 
+  __darwinAllowLocalNetworking = true;
+
   buildPhase = ''
     runHook preBuild
 
@@ -86,7 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
   updateScript = ./update.sh;
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     changelog = "https://github.com/transloadit/uppy/releases/tag/%40uppy%2Fcompanion%40${finalAttrs.version}";
     description = "Server integration for Uppy file uploader";
     homepage = "https://uppy.io/";
