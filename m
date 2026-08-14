From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] scalafmt: fill in meta
Date: Fri, 14 Aug 2026 21:13:19 +0000
Message-ID: <552790.patch.aa456b2c6e35@nixpkgs.nixlore.dev>
In-Reply-To: <552790@nixpkgs.nixlore.dev>
References: <552790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552790/commits/aa456b2c6e3545a90806a6dc4931d20a5a74f10f
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The jars come prebuilt out of Maven Central, so sourceProvenance is
binaryBytecode rather than the fromSource default.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sc/scalafmt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sc/scalafmt/package.nix b/pkgs/by-name/sc/scalafmt/package.nix
index c7c177e5e7b6..2db0db749739 100644
--- a/pkgs/by-name/sc/scalafmt/package.nix
+++ b/pkgs/by-name/sc/scalafmt/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Opinionated code formatter for Scala";
     homepage = "http://scalameta.org/scalafmt";
+    changelog = "https://github.com/scalameta/scalafmt/releases/tag/v${version}";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       agilesteel
