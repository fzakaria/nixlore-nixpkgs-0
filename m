From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.hpuefi-mod: fix build
Date: Mon, 23 Feb 2026 08:31:17 +0000
Message-ID: <493240.patch.e1b090a65c69@nixpkgs.nixlore.dev>
In-Reply-To: <493240@nixpkgs.nixlore.dev>
References: <493240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493240/commits/e1b090a65c6926d62049d9fa0901ab4bbb5070c3
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hpuefi-mod/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/hpuefi-mod/default.nix b/pkgs/os-specific/linux/hpuefi-mod/default.nix
index 1bbd762a9370..a2092b95f796 100644
--- a/pkgs/os-specific/linux/hpuefi-mod/default.nix
+++ b/pkgs/os-specific/linux/hpuefi-mod/default.nix
@@ -31,7 +31,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   prePatch = ''
     substituteInPlace "Makefile" \
-      --replace depmod \#
+      --replace-fail depmod \#
+  '';
+
+  postPatch = ''
+    substituteInPlace hpuefi.h \
+      --replace-fail '&((p)->flags)' '(unsigned long *)&((p)->flags)'
   '';
 
   meta = {
