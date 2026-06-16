From: "Jonathan Stacks" <jonstacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sprite: disable upgrade check warning
Date: Tue, 16 Jun 2026 07:39:26 +0000
Message-ID: <532217.patch.f564452693cc@nixpkgs.nixlore.dev>
In-Reply-To: <532217@nixpkgs.nixlore.dev>
References: <532217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532217/commits/f564452693ccbd1e3a0116d5cfa3155c60568ec7
X-GitHub-Login: jonstacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.5 Flash)
Signed-off-by: Jonathan Stacks <jonstacks@users.noreply.github.com>
---
 pkgs/by-name/sp/sprite/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/sprite/package.nix b/pkgs/by-name/sp/sprite/package.nix
index 003d65b1a07d..4532980a4c1c 100644
--- a/pkgs/by-name/sp/sprite/package.nix
+++ b/pkgs/by-name/sp/sprite/package.nix
@@ -5,6 +5,7 @@
   versionCheckHook,
   autoPatchelfHook,
   writableTmpDirAsHomeHook,
+  makeWrapper,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sprite";
@@ -26,11 +27,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = ".";
 
-  nativeBuildInputs = lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
+  nativeBuildInputs = [ makeWrapper ] ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
 
   installPhase = ''
     mkdir -p $out/bin
     install -m 755 sprite $out/bin/
+    wrapProgram $out/bin/sprite --set UPGRADE_CHECK false
   '';
 
   passthru.updateScript = ./update.sh;
