From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-lint: modernize
Date: Mon, 17 Aug 2026 05:40:38 +0000
Message-ID: <553532.patch.aca99e147c3c@nixpkgs.nixlore.dev>
In-Reply-To: <553532@nixpkgs.nixlore.dev>
References: <553532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553532/commits/aca99e147c3c694b4cedac84a36fa4486c860963
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 maintainers/scripts/nixpkgs-lint.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/maintainers/scripts/nixpkgs-lint.nix b/maintainers/scripts/nixpkgs-lint.nix
index 1cfd2913ef35..bbe7171d1717 100644
--- a/maintainers/scripts/nixpkgs-lint.nix
+++ b/maintainers/scripts/nixpkgs-lint.nix
@@ -10,6 +10,9 @@ stdenv.mkDerivation {
   pname = "nixpkgs-lint";
   version = "1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [
     perl
@@ -20,16 +23,20 @@ stdenv.mkDerivation {
   dontBuild = true;
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     cp ${./nixpkgs-lint.pl} $out/bin/nixpkgs-lint
     # make the built version hermetic
     substituteInPlace  $out/bin/nixpkgs-lint \
       --replace-fail "#! /usr/bin/env nix-shell" "#! ${lib.getExe perl}"
     wrapProgram $out/bin/nixpkgs-lint --set PERL5LIB $PERL5LIB
+
+    runHook postInstall
   '';
 
   meta = {
-    description = "A utility for Nixpkgs contributors to check Nixpkgs for common errors";
+    description = "Utility for Nixpkgs contributors to check Nixpkgs for common errors";
     mainProgram = "nixpkgs-lint";
     platforms = lib.platforms.unix;
   };
