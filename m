From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] icingaweb2-ipl: use strictDeps and structuredAttrs, switch to finalAttrs
Date: Mon, 13 Jul 2026 21:36:33 +0000
Message-ID: <541605.patch.f3ef11b6884f@nixpkgs.nixlore.dev>
In-Reply-To: <541605@nixpkgs.nixlore.dev>
References: <541605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541605/commits/f3ef11b6884ffe645dbe40bbc84da24f2759c02d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/icingaweb2/ipl.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/icingaweb2/ipl.nix b/pkgs/servers/icingaweb2/ipl.nix
index e068d379e3e7..66d86299d3c2 100644
--- a/pkgs/servers/icingaweb2/ipl.nix
+++ b/pkgs/servers/icingaweb2/ipl.nix
@@ -5,17 +5,20 @@
   nixosTests,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "icingaweb2-ipl";
   version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "Icinga";
     repo = "icinga-php-library";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-rtaXcJGguVZrdH7y3Ex/hgb+5oC+rrkrhllYHMQr9ns=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   installPhase = ''
     mkdir -p "$out"
     cp -r * "$out"
@@ -33,4 +36,4 @@ stdenvNoCC.mkDerivation rec {
       helsinki-Jo
     ];
   };
-}
+})
