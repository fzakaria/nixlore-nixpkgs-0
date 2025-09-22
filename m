From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/75] wine: lib.concatLists map -> lib.concatMap
Date: Mon, 22 Sep 2025 23:31:35 +0000
Message-ID: <445357.patch.991056ded2f5@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/991056ded2f5221b24cd1079b829d5dbebcf9bd1
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/util.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/wine/util.nix b/pkgs/applications/emulators/wine/util.nix
index 5eb27588f653..729af9ba1eac 100644
--- a/pkgs/applications/emulators/wine/util.nix
+++ b/pkgs/applications/emulators/wine/util.nix
@@ -1,6 +1,6 @@
 { lib }:
 rec {
   toPackages = pkgNames: pkgs: map (pn: lib.getAttr pn pkgs) pkgNames;
-  toBuildInputs = pkgArches: archPkgs: lib.concatLists (map archPkgs pkgArches);
+  toBuildInputs = pkgArches: archPkgs: lib.concatMap archPkgs pkgArches;
   mkBuildInputs = pkgArches: pkgNames: toBuildInputs pkgArches (toPackages pkgNames);
 }
