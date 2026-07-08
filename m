From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] cosmic-applibrary: override cosmic-app-library's meta.platforms to enable building in hydra
Date: Wed, 08 Jul 2026 07:12:32 +0000
Message-ID: <539492.patch.b4934fe180c5@nixpkgs.nixlore.dev>
In-Reply-To: <539492@nixpkgs.nixlore.dev>
References: <539492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539492/commits/b4934fe180c5e821a297479335a5a9be1501c064
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-applibrary/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-applibrary/package.nix b/pkgs/by-name/co/cosmic-applibrary/package.nix
index 2eca8c3ff7d9..903536f01316 100644
--- a/pkgs/by-name/co/cosmic-applibrary/package.nix
+++ b/pkgs/by-name/co/cosmic-applibrary/package.nix
@@ -1,5 +1,6 @@
-{ cosmic-app-library }:
+{ cosmic-app-library, lib }:
 
 cosmic-app-library.overrideAttrs (oldAttrs: {
   pname = "cosmic-applibrary";
+  meta.platforms = lib.platforms.linux;
 })
