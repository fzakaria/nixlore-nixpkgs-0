From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traefik: Reenable upstream package checks
Date: Fri, 05 Jun 2026 16:17:34 +0000
Message-ID: <528489.patch.4205569e2830@nixpkgs.nixlore.dev>
In-Reply-To: <528489@nixpkgs.nixlore.dev>
References: <528489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528489/commits/4205569e283098ffb032919ba9f15d4c53286dff
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those appear to have been disabled in
c3c876462b1884d77e7b3d41740b07977a27c1e6 with no clear indication of
why.
---
 pkgs/by-name/tr/traefik/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
index 121f91e360aa..e2491a289edd 100644
--- a/pkgs/by-name/tr/traefik/package.nix
+++ b/pkgs/by-name/tr/traefik/package.nix
@@ -36,8 +36,6 @@ buildGo125Module (finalAttrs: {
     ldflags+=" -X github.com/traefik/traefik/v${lib.versions.major finalAttrs.version}/pkg/version.Codename=$CODENAME"
   '';
 
-  doCheck = false;
-
   passthru.tests = {
     inherit (nixosTests) traefik;
   };
