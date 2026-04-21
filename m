From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] xcode: default to latest xcode
Date: Tue, 21 Apr 2026 14:27:38 +0000
Message-ID: <512100.patch.8f0495fd3682@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/8f0495fd368203b25d4ba348adba482b20bd9240
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/xcode/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
index 0984b319ddbd..e73ad37fcade 100644
--- a/pkgs/os-specific/darwin/xcode/default.nix
+++ b/pkgs/os-specific/darwin/xcode/default.nix
@@ -136,10 +136,5 @@ lib.makeExtensible (self: {
   xcode_26_6 = requireXcode "26.6_Universal" "sha256-D2xuCXVhTLJLScQ1sxaVH8nANfgkm7/+9iYdi7/FCLI=";
   xcode_26_6_Apple_silicon = requireXcode "26.6_Apple_silicon" "sha256-UOtZRrSPNhwCLGgpNJTPrdOrVKq+7UHnUJjlxakZmOA=";
   xcode_27 = requireXcode "27" "sha256-k0YuMjPbP5Adnnx6KhQXGRi8kRLPpXJN+EUxpqYHwOE=";
-  xcode =
-    self."xcode_${
-      lib.replaceStrings [ "." ] [ "_" ] (
-        if (stdenv.targetPlatform ? xcodeVer) then stdenv.targetPlatform.xcodeVer else "12.3"
-      )
-    }";
+  xcode = self.xcode_27;
 })
