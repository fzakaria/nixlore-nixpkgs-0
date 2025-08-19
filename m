From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vessel: deprecate phases
Date: Tue, 19 Aug 2025 19:35:09 +0000
Message-ID: <435079.patch.839f81216468@nixpkgs.nixlore.dev>
In-Reply-To: <435079@nixpkgs.nixlore.dev>
References: <435079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435079/commits/839f8121646857dbe241804b092a1f93aa903b1c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/vessel/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/games/vessel/default.nix b/pkgs/games/vessel/default.nix
index 0aad0143aa60..353f05a157d1 100644
--- a/pkgs/games/vessel/default.nix
+++ b/pkgs/games/vessel/default.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation rec {
     else
       throw "unsupported platform ${stdenv.hostPlatform.system} only i686-linux supported for now.";
 
-  phases = "installPhase";
   ld_preload = ./isatty.c;
 
   libPath =
@@ -44,7 +43,7 @@ stdenv.mkDerivation rec {
       alsa-lib
     ];
 
-  installPhase = ''
+  buildCommand = ''
     mkdir -p $out/libexec/strangeloop/vessel/
     mkdir -p $out/bin
 
