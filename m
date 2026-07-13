From: "Peter Kaukov" <peter@kaukov.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ani-skip: 1.0.1 -> 1.2.1
Date: Mon, 13 Jul 2026 09:03:50 +0000
Message-ID: <541362.patch.e664c0e5dde7@nixpkgs.nixlore.dev>
In-Reply-To: <541362@nixpkgs.nixlore.dev>
References: <541362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541362/commits/e664c0e5dde7cb80470ab0642fe9c6d5b8423ca1
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ani-skip/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ani-skip/package.nix b/pkgs/by-name/an/ani-skip/package.nix
index 2cb08aba8adb..aee0d02e5436 100644
--- a/pkgs/by-name/an/ani-skip/package.nix
+++ b/pkgs/by-name/an/ani-skip/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ani-skip";
-  version = "1.0.1";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "synacktraa";
     repo = "ani-skip";
     tag = finalAttrs.version;
-    hash = "sha256-VEEG3d6rwTAS7/+gBKHFKIg9zFfBu5eBOu6Z23621gM=";
+    hash = "sha256-8EXJIY/YqTe2H0JDX/feMISCnHl2zs1LnvBkEk7Sss0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -D skip.lua $out/share/mpv/scripts/skip.lua
+    install -D integrations/mpv.lua $out/share/mpv/scripts/skip.lua
     install -Dm 755 ani-skip $out/bin/ani-skip
 
     runHook postInstall
