From: =?utf-8?q?L=C3=A9ana?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmonad-with-packages: use haskellPackages from ghcWithPackages
Date: Fri, 23 Oct 2026 15:27:46 +0000
Message-ID: <577917.patch.979bc355589c@nixpkgs.nixlore.dev>
In-Reply-To: <577917@nixpkgs.nixlore.dev>
References: <577917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577917/commits/979bc355589c573784de662c4f5088180c4268a9
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a37f59f0636f..73b4c1f7ecb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9156,7 +9156,7 @@ with pkgs;
 
   xmonad-with-packages = callPackage ../applications/window-managers/xmonad/wrapper.nix {
     inherit (haskellPackages) ghcWithPackages;
-    packages = _: [ haskellPackages.xmonad-contrib ];
+    packages = haskPkgs: [ haskPkgs.xmonad-contrib ];
   };
 
   xmonadctl = callPackage ../applications/window-managers/xmonad/xmonadctl.nix {
