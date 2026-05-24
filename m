From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openclaw: use pnpm_11 with default nodejs
Date: Sun, 24 May 2026 16:45:35 +0000
Message-ID: <523677.patch.a28ca67290bf@nixpkgs.nixlore.dev>
In-Reply-To: <523677@nixpkgs.nixlore.dev>
References: <523677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523677/commits/a28ca67290bf1ab74e89191806fe26d437b2db38
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that libuv's kqueue assertion is fixed, openclaw no longer needs
the nodejs_22 workaround for pnpm and can use pnpm_11 with its default
Node.js (24.15.0).

Assisted-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/op/openclaw/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index 943708f53a6a..0201d51abc79 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -13,9 +13,6 @@
   installShellFiles,
   version ? "2026.5.12",
 }:
-let
-  pnpm = pnpm_11.override { nodejs = nodejs_22; };
-in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openclaw";
   version = version;
@@ -31,7 +28,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    inherit pnpm;
+    pnpm = pnpm_11;
     fetcherVersion = 4;
     hash = finalAttrs.pnpmDepsHash;
   };
@@ -40,7 +37,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pnpmConfigHook
-    pnpm
+    pnpm_11
     nodejs_22
     makeWrapper
     installShellFiles
