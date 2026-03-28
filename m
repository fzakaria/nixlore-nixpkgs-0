From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mmixware: prevent buffer-overflow error
Date: Sat, 28 Mar 2026 05:05:00 +0000
Message-ID: <504287.patch.607c128ed13a@nixpkgs.nixlore.dev>
In-Reply-To: <504287@nixpkgs.nixlore.dev>
References: <504287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504287/commits/607c128ed13ab422fb3d3fafc65002e3c6529480
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmixware/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mm/mmixware/package.nix b/pkgs/by-name/mm/mmixware/package.nix
index 488792b4f6dc..505f0d9726e6 100644
--- a/pkgs/by-name/mm/mmixware/package.nix
+++ b/pkgs/by-name/mm/mmixware/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  tetex,
+  texliveMedium,
 }:
 
 stdenv.mkDerivation {
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
     "-std=gnu17"
   ];
 
-  nativeBuildInputs = [ tetex ];
+  nativeBuildInputs = [ texliveMedium ];
   enableParallelBuilding = true;
 
   makeFlags = [
