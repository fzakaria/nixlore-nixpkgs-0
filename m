From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpio-utils: fix makeFlags
Date: Sun, 30 Nov 2025 05:11:52 +0000
Message-ID: <466484.patch.6ae51273dda6@nixpkgs.nixlore.dev>
In-Reply-To: <466484@nixpkgs.nixlore.dev>
References: <466484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466484/commits/6ae51273dda680f7d2874a31ffc26aede3d890e8
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpio-utils/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpio-utils/package.nix b/pkgs/by-name/gp/gpio-utils/package.nix
index 75bdf6434e6a..c391a5b72655 100644
--- a/pkgs/by-name/gp/gpio-utils/package.nix
+++ b/pkgs/by-name/gp/gpio-utils/package.nix
@@ -8,7 +8,10 @@ stdenv.mkDerivation {
   pname = "gpio-utils";
   version = linux.version;
 
-  inherit (linux) src makeFlags;
+  inherit (linux) src;
+  makeFlags = linux.commonMakeFlags ++ [
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
 
   preConfigure = ''
     cd tools/gpio
