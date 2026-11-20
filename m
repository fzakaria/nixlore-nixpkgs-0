From: "Damien Nguyen" <ngn.damien@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openocd: build jimtcl without SDL support for OpenOCD
Date: Fri, 20 Nov 2026 17:28:14 +0000
Message-ID: <590933.patch.7d812c9a6e9a@nixpkgs.nixlore.dev>
In-Reply-To: <590933@nixpkgs.nixlore.dev>
References: <590933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590933/commits/7d812c9a6e9a15fa170d128d894c7645a466331d
X-GitHub-Login: Takishima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openocd/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openocd/package.nix b/pkgs/by-name/op/openocd/package.nix
index 8f71e54961a8..71c179a4731d 100644
--- a/pkgs/by-name/op/openocd/package.nix
+++ b/pkgs/by-name/op/openocd/package.nix
@@ -22,7 +22,8 @@ let
 
   # OpenOCD needs JimTcl 0.82 and fails to build with the latest version (0.84).
   # When updating OpenOCD, check which JimTcl version its jimtcl submodule uses.
-  jimtcl_0_82 = jimtcl.overrideAttrs (oldAttrs: rec {
+  # OpenOCD does not use Jim's SDL extension, so leave SDL out of the closure.
+  jimtcl_0_82 = (jimtcl.override { SDLSupport = false; }).overrideAttrs (oldAttrs: rec {
     version = "0.82";
     src = oldAttrs.src.override {
       rev = version;
