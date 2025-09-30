From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/61] nvtopPackages.apple: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:24 +0000
Message-ID: <447364.patch.a0686081fe12@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/a0686081fe12cdbdf3260c0ade2cb391a03a5d73
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/nvtop/build-nvtop.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix
index 79721da656b4..df66ef58e24a 100644
--- a/pkgs/tools/system/nvtop/build-nvtop.nix
+++ b/pkgs/tools/system/nvtop/build-nvtop.nix
@@ -9,7 +9,6 @@
   ncurses,
   testers,
   udev,
-  apple-sdk_12,
   addDriverRunpath,
   amd ? false,
   intel ? false,
@@ -77,7 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux udev
-  ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk_12
   ++ lib.optional nvidia cudatoolkit
   ++ lib.optional needDrm libdrm;
 
