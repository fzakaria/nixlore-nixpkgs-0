From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/25] enlightenment.ephoto: migrate to finalAttrs
Date: Tue, 20 Oct 2026 11:52:26 +0000
Message-ID: <576368.patch.eee9b89e6041@nixpkgs.nixlore.dev>
In-Reply-To: <576368@nixpkgs.nixlore.dev>
References: <576368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576368/commits/eee9b89e6041ba4fddc81359ea3d10c3989acb6b
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-opus-4-8
---
 pkgs/desktops/enlightenment/ephoto/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/enlightenment/ephoto/default.nix b/pkgs/desktops/enlightenment/ephoto/default.nix
index 5d3470a2ac91..768f99e1ffa2 100644
--- a/pkgs/desktops/enlightenment/ephoto/default.nix
+++ b/pkgs/desktops/enlightenment/ephoto/default.nix
@@ -9,12 +9,12 @@
   directoryListingUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ephoto";
   version = "1.6.0";
 
   src = fetchurl {
-    url = "https://download.enlightenment.org/rel/apps/${pname}/${pname}-${version}.tar.xz";
+    url = "https://download.enlightenment.org/rel/apps/ephoto/ephoto-${finalAttrs.version}.tar.xz";
     hash = "sha256-Nrxz884b+cYGYw0AMdFimhFZEeeLeW/R+QMitYhmcNM=";
   };
 
@@ -38,4 +38,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     teams = [ lib.teams.enlightenment ];
   };
-}
+})
