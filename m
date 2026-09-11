From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] quba: use default _7zz unpack options
Date: Fri, 11 Sep 2026 02:41:07 +0000
Message-ID: <562093.patch.af82473316b0@nixpkgs.nixlore.dev>
In-Reply-To: <562093@nixpkgs.nixlore.dev>
References: <562093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562093/commits/af82473316b0c5c709ca5962d12f23bf79f1829c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The _7zz unpack hook now passes -sns- -snld by default.
---
 pkgs/by-name/qu/quba/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quba/package.nix b/pkgs/by-name/qu/quba/package.nix
index 05bd32f69404..08f405dcf43c 100644
--- a/pkgs/by-name/qu/quba/package.nix
+++ b/pkgs/by-name/qu/quba/package.nix
@@ -66,7 +66,7 @@ let
       hash = "sha256-dVi4PAOEfIcqgP5ljqvN4X2y4fAuq1p5xDFBUI/YW6I=";
     };
 
-    unpackCmd = "7zz x -bd -osource -xr'!*/Applications' -xr'!*com.apple.provenance' $curSrc";
+    unpackCmd = "7zz x -bd -sns- -snld -osource -xr'!*/Applications' $curSrc";
 
     nativeBuildInputs = [ _7zz ];
 
