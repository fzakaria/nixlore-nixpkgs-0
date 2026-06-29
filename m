From: "Gabriel Garnica" <base@gbr.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] helium: linter fixes
Date: Mon, 29 Jun 2026 19:40:20 +0000
Message-ID: <536771.patch.b27bcb1499d9@nixpkgs.nixlore.dev>
In-Reply-To: <536771@nixpkgs.nixlore.dev>
References: <536771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536771/commits/b27bcb1499d9fa3744b2255bfc71eb1424d02440
X-GitHub-Login: garnicag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helium/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/he/helium/package.nix b/pkgs/by-name/he/helium/package.nix
index 7a0e77b07de7..34827416173b 100644
--- a/pkgs/by-name/he/helium/package.nix
+++ b/pkgs/by-name/he/helium/package.nix
@@ -15,12 +15,9 @@ let
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
 in
-appimageTools.wrapType2 {
+(appimageTools.wrapType2 {
   inherit pname version src;
 
-  strictDeps = true;
-  __structuredAttrs = true;
-
   extraPkgs = pkgs: [ ];
 
   extraInstallCommands = ''
@@ -47,4 +44,7 @@ appimageTools.wrapType2 {
     maintainers = with lib.maintainers; [ jupiterScope ];
     platforms = [ "x86_64-linux" ];
   };
-}
+}).overrideAttrs (old: {
+  strictDeps = true;
+  __structuredAttrs = true;
+})
