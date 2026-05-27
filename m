From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/43] astromenace: switch to finalAttrs pattern
Date: Wed, 27 May 2026 14:53:33 +0000
Message-ID: <524874.patch.49fc613b31bc@nixpkgs.nixlore.dev>
In-Reply-To: <524874@nixpkgs.nixlore.dev>
References: <524874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524874/commits/49fc613b31bcc5568b61cc2b996053e15b9e6e06
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astromenace/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/astromenace/package.nix b/pkgs/by-name/as/astromenace/package.nix
index 38960e4bc225..ddf6ff4b6794 100644
--- a/pkgs/by-name/as/astromenace/package.nix
+++ b/pkgs/by-name/as/astromenace/package.nix
@@ -21,14 +21,14 @@
   runtimeShell,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "astromenace";
   version = "1.4.3";
 
   src = fetchFromGitHub {
     owner = "viewizard";
     repo = "astromenace";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-W6d+8iw7/r2qJbE75U7egxqvK2HXaKzk+GtnspZRAxk=";
   };
 
@@ -84,4 +84,4 @@ stdenv.mkDerivation rec {
     mainProgram = "astromenace";
     maintainers = with lib.maintainers; [ fgaz ];
   };
-}
+})
