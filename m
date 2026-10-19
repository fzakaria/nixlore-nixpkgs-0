From: "Lythe Marvin Lacre" <vcs@4rsxyzt.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.v4l2loopback: fix modules.devname conflict
Date: Mon, 19 Oct 2026 06:49:53 +0000
Message-ID: <575861.patch.40df9d166b82@nixpkgs.nixlore.dev>
In-Reply-To: <575861@nixpkgs.nixlore.dev>
References: <575861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575861/commits/40df9d166b82632b15bbbe159192ece0d4aa1bb1
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/v4l2loopback/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/v4l2loopback/default.nix b/pkgs/os-specific/linux/v4l2loopback/default.nix
index 5325b0608b78..8c113cb84234 100644
--- a/pkgs/os-specific/linux/v4l2loopback/default.nix
+++ b/pkgs/os-specific/linux/v4l2loopback/default.nix
@@ -24,11 +24,6 @@ stdenv.mkDerivation rec {
     "pic"
   ];
 
-  preBuild = ''
-    substituteInPlace Makefile --replace-fail "modules_install" "INSTALL_MOD_PATH=$out modules_install"
-    sed -i '/depmod/d' Makefile
-  '';
-
   # Don't use makeFlags for this
   postBuild = ''
     make utils
@@ -51,6 +46,11 @@ stdenv.mkDerivation rec {
     "v4l2loopback.ko"
   ];
 
+  installFlags = [
+    "DEPMOD=true"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
