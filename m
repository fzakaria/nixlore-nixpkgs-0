From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] iverilog: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:13:03 +0000
Message-ID: <598343.patch.ad07459244a5@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/ad07459244a57eb1b0cd8c89bcecf5dfece29205
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/iverilog/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/iv/iverilog/package.nix b/pkgs/by-name/iv/iverilog/package.nix
index d5cf8f12a57e..c2577e5ecad3 100644
--- a/pkgs/by-name/iv/iverilog/package.nix
+++ b/pkgs/by-name/iv/iverilog/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoconf,
+  bashNonInteractive,
   bison,
   bzip2,
   flex,
@@ -27,6 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SfODx7K3UrDHMoKCbMFpxo4t9j9vG1oWF0RFS3dSUm4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoconf
     bison
@@ -47,7 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
     readline
     zlib
-  ];
+  ]
+  # Shebang of iverilog-vpi
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
 
   preConfigure = "sh autoconf.sh";
 
