From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/34] wine: lib.concatLists map -> lib.concatMap
Date: Sun, 26 Oct 2025 11:12:48 +0000
Message-ID: <455788.patch.481c1947c924@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/481c1947c9248cf58467bb02c30af7b09fff423f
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
