From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] sbt: 1.12.13 -> 2.0.6
Date: Fri, 14 Aug 2026 21:11:53 +0000
Message-ID: <552788.patch.a76f1df43198@nixpkgs.nixlore.dev>
In-Reply-To: <552788@nixpkgs.nixlore.dev>
References: <552788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552788/commits/a76f1df43198a47fd9759d6fcfbada2dddb66ee6
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is packaged here is the runner, not the build tool a project uses:
each project declares its own version in project/build.properties, which
the 2.x runner reads and honours, so existing 1.x builds keep working.
Verified against a project pinned to 1.12.15, where `sbt --version`
reports the runner as 2.0.6 and the project as 1.12.15.

A directory with no project/build.properties now falls back to 2.0.6.

Supersedes https://github.com/NixOS/nixpkgs/pull/537442.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sb/sbt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sb/sbt/package.nix b/pkgs/by-name/sb/sbt/package.nix
index 0c751e302e2e..e9b7a17ebf31 100644
--- a/pkgs/by-name/sb/sbt/package.nix
+++ b/pkgs/by-name/sb/sbt/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sbt";
-  version = "1.12.13";
+  version = "2.0.6";
 
   src = fetchurl {
     url = "https://github.com/sbt/sbt/releases/download/v${finalAttrs.version}/sbt-${finalAttrs.version}.tgz";
-    hash = "sha256-gmcpLmAjXGDC0l6ho48lyS1uxHdY1SImNrjB7PCM1ec=";
+    hash = "sha256-YM54pQtya1szKlJ342PWfAKPFqOhUVf3ikFsCylJvG0=";
   };
 
   postPatch = ''
