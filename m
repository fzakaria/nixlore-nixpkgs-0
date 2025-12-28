From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zef: fix missing rakudo path in wrapper
Date: Sun, 28 Dec 2025 10:58:11 +0000
Message-ID: <474773.patch.2e48107c5726@nixpkgs.nixlore.dev>
In-Reply-To: <474773@nixpkgs.nixlore.dev>
References: <474773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474773/commits/2e48107c5726d4b307c6e8df587fbc1b40d37c99
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/zef.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/rakudo/zef.nix b/pkgs/development/interpreters/rakudo/zef.nix
index c7e1c11d3ae5..7ca1a948d207 100644
--- a/pkgs/development/interpreters/rakudo/zef.nix
+++ b/pkgs/development/interpreters/rakudo/zef.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup = ''
-    wrapProgram $out/bin/zef --prefix RAKUDOLIB , "inst#$out"
+    wrapProgram $out/bin/zef --prefix PATH : ${lib.makeBinPath [ rakudo ]} --prefix RAKUDOLIB , "inst#$out"
   '';
 
   meta = {
