From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] metals: fill in meta
Date: Fri, 14 Aug 2026 21:08:00 +0000
Message-ID: <552786.patch.881b2476ddd9@nixpkgs.nixlore.dev>
In-Reply-To: <552786@nixpkgs.nixlore.dev>
References: <552786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552786/commits/881b2476ddd91d8781b91a26e6a1457bd19ab20f
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.platforms was absent rather than wrong, and check-meta only applies
the platform check when the attribute exists, so metals was offered on
every system including those with no jre.

coursier fetches prebuilt jars, so sourceProvenance is binaryBytecode.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/me/metals/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
index 6b78d00050f3..1168fcded01a 100644
--- a/pkgs/by-name/me/metals/package.nix
+++ b/pkgs/by-name/me/metals/package.nix
@@ -49,9 +49,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://scalameta.org/metals/";
+    changelog = "https://github.com/scalameta/metals/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     description = "Language server for Scala";
     mainProgram = "metals";
+    # a jar plus a launcher wrapper, so it runs wherever the jre does
+    platforms = jre.meta.platforms;
     maintainers = with lib.maintainers; [
       agilesteel
       fabianhjr
