From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] metals: run the install hooks
Date: Fri, 14 Aug 2026 21:07:59 +0000
Message-ID: <552786.patch.f79ea25431a1@nixpkgs.nixlore.dev>
In-Reply-To: <552786@nixpkgs.nixlore.dev>
References: <552786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552786/commits/f79ea25431a11532af3a5266ff123f664dc47ae4
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

installPhase called neither runHook preInstall nor runHook postInstall,
so overrideAttrs (_: { postInstall = ...; }) was silently dropped.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/me/metals/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
index 6a0821616f11..6b78d00050f3 100644
--- a/pkgs/by-name/me/metals/package.nix
+++ b/pkgs/by-name/me/metals/package.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
   dontUnpack = true;
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
 
     makeWrapper ${jre}/bin/java $out/bin/metals \
@@ -28,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper ${jre}/bin/java $out/bin/metals-mcp \
       --add-flags "${extraJavaOpts} -cp $CLASSPATH scala.meta.metals.McpMain"
+
+    runHook postInstall
   '';
 
   passthru.deps = stdenv.mkDerivation {
