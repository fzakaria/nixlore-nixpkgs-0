From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debase: fix darwin build
Date: Thu, 21 May 2026 06:43:36 +0000
Message-ID: <522498.patch.30cc15537724@nixpkgs.nixlore.dev>
In-Reply-To: <522498@nixpkgs.nixlore.dev>
References: <522498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522498/commits/30cc15537724eada47c9dad28e27487247646051
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra: https://hydra.nixos.org/build/328831410
ZHF: https://github.com/NixOS/nixpkgs/issues/516381

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/de/debase/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/debase/package.nix b/pkgs/by-name/de/debase/package.nix
index a4c62745cb7d..5afb703d27a7 100644
--- a/pkgs/by-name/de/debase/package.nix
+++ b/pkgs/by-name/de/debase/package.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
     # fix build with gcc15
     substituteInPlace lib/Makefile \
       --replace-fail './configure' './configure cf_cv_type_of_bool=bool'
+
+    sed -i '1s/^/#include <stdbool.h>/' ./lib/ncurses/include/curses.h.in
   '';
 
   patches = [
