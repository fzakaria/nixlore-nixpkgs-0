From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] fwupd-efi: inherit metadata from `fwupd`
Date: Wed, 05 Aug 2026 02:31:56 +0000
Message-ID: <549373.patch.572b8383aff8@nixpkgs.nixlore.dev>
In-Reply-To: <549373@nixpkgs.nixlore.dev>
References: <549373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549373/commits/572b8383aff8e25b5686f8f3d85f8272b9559d89
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fwupd-efi/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fw/fwupd-efi/package.nix b/pkgs/by-name/fw/fwupd-efi/package.nix
index e1691b838d3d..1879161a4e5d 100644
--- a/pkgs/by-name/fw/fwupd-efi/package.nix
+++ b/pkgs/by-name/fw/fwupd-efi/package.nix
@@ -8,6 +8,7 @@
   gnu-efi,
   python3,
   python3Packages,
+  fwupd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -52,10 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    homepage = "https://fwupd.org/";
-    maintainers = [ ];
+    inherit (fwupd.meta)
+      homepage
+      maintainers
+      license
+      platforms
+      ;
     teams = [ lib.teams.boot-security ];
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.linux;
   };
 })
