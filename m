From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] coursier: fill in meta
Date: Fri, 14 Aug 2026 21:06:35 +0000
Message-ID: <552784.patch.e75a833b889d@nixpkgs.nixlore.dev>
In-Reply-To: <552784@nixpkgs.nixlore.dev>
References: <552784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552784/commits/e75a833b889dad31243f595b43a3b20794a63ae9
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The launcher ships prebuilt coursier/bootstrap/launcher classes, so
sourceProvenance is binaryBytecode rather than the fromSource default.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/co/coursier/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/coursier/package.nix b/pkgs/by-name/co/coursier/package.nix
index f2b13b578e5c..94f1b392d02b 100644
--- a/pkgs/by-name/co/coursier/package.nix
+++ b/pkgs/by-name/co/coursier/package.nix
@@ -68,8 +68,10 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = "https://get-coursier.io/";
+    changelog = "https://github.com/coursier/coursier/releases/tag/v${version}";
     description = "Scala library to fetch dependencies from Maven / Ivy repositories";
     mainProgram = "cs";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       adelbertc
