From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] mill: pin JAVA_HOME rather than defaulting it
Date: Fri, 14 Aug 2026 21:09:07 +0000
Message-ID: <552787.patch.867a1a78a39f@nixpkgs.nixlore.dev>
In-Reply-To: <552787@nixpkgs.nixlore.dev>
References: <552787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552787/commits/867a1a78a39fedb088832daef84755733b26dafb
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--set-default left an ambient JAVA_HOME in charge, so overriding jre had
no effect on the daemon mill starts. Also switches to jre.home, which is
the attribute meant for this, and to lib.makeBinPath for the PATH entry.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/mi/mill/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
index e033a72710d1..086d7a829ed4 100644
--- a/pkgs/by-name/mi/mill/package.nix
+++ b/pkgs/by-name/mi/mill/package.nix
@@ -68,8 +68,8 @@ stdenvNoCC.mkDerivation rec {
     install -Dm 555 $src $out/bin/.mill-wrapped
     # can't use wrapProgram because it sets --argv0
     makeWrapper $out/bin/.mill-wrapped $out/bin/mill \
-      --prefix PATH : "${jre}/bin" \
-      --set-default JAVA_HOME "${jre}"
+      --prefix PATH : "${lib.makeBinPath [ jre ]}" \
+      --set JAVA_HOME "${jre.home}"
 
     runHook postInstall
   '';
