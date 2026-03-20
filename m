From: "Michael Evans" <michaelgrahamevans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cantarell-fonts: remove ad-hoc fix
Date: Fri, 20 Mar 2026 16:17:32 +0000
Message-ID: <501667.patch.f3bc304e73b6@nixpkgs.nixlore.dev>
In-Reply-To: <501667@nixpkgs.nixlore.dev>
References: <501667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501667/commits/f3bc304e73b6ed9651ac00904529a089b8aa50b9
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/50855#issuecomment-1809263970
---
 pkgs/by-name/ca/cantarell-fonts/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/ca/cantarell-fonts/package.nix b/pkgs/by-name/ca/cantarell-fonts/package.nix
index 0fc209464ea1..b0c3a47edf08 100644
--- a/pkgs/by-name/ca/cantarell-fonts/package.nix
+++ b/pkgs/by-name/ca/cantarell-fonts/package.nix
@@ -33,12 +33,6 @@ stdenv.mkDerivation rec {
     appstream-glib
   ];
 
-  # ad-hoc fix for https://github.com/NixOS/nixpkgs/issues/50855
-  # until we fix gettext's envHook
-  preBuild = ''
-    export GETTEXTDATADIRS="$GETTEXTDATADIRS_FOR_BUILD"
-  '';
-
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
   outputHash = "sha256-OjHj4h3n+/ozbrLaiH4bGppQ+2LA2RB/sZQVO9EPOEw=";
