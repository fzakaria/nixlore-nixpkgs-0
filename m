From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdmfec: drop
Date: Mon, 26 Oct 2026 07:33:04 +0000
Message-ID: <579112.patch.aa45655382e2@nixpkgs.nixlore.dev>
In-Reply-To: <579112@nixpkgs.nixlore.dev>
References: <579112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579112/commits/aa45655382e2dd5b91a8da6f9d63308cc5110b67
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vd/vdmfec/package.nix | 31 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/vd/vdmfec/package.nix

diff --git a/pkgs/by-name/vd/vdmfec/package.nix b/pkgs/by-name/vd/vdmfec/package.nix
deleted file mode 100644
index 26fd1a476ecc..000000000000
--- a/pkgs/by-name/vd/vdmfec/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoreconfHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vdmfec";
-  version = "1.0";
-
-  src = fetchurl {
-    url = "https://members.tripod.com/professor_tom/archives/vdmfec-${finalAttrs.version}.tgz";
-    sha256 = "0i7q4ylx2xmzzq778anpkj4nqir5gf573n1lbpxnbc10ymsjq2rm";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-  ];
-
-  meta = {
-    description = "Program that adds error correction blocks";
-    homepage = "http://members.tripod.com/professor_tom/archives/index.html";
-    maintainers = [ lib.maintainers.ar1a ];
-    license = with lib.licenses; [
-      gpl2 # for vdmfec
-      bsd2 # for fec
-    ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 059957eb4015..c9efde4d8636 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2784,6 +2784,7 @@ mapAliases {
   vcstool = throw "'vcstool' has been removed, as it has been unmaintained upstream since January 2022. Please switch to 'vcs2l'"; # Added 2026-03-13
   vdhcoapp = throw "VDH >= 10 doesn't require a companion app and the repo has been archived."; # Added 2026-01-26
   vdirsyncerStable = throw "'vdirsyncerStable' has been renamed to/replaced by 'vdirsyncer'"; # Converted to throw 2025-10-27
+  vdmfec = throw "'vdmfec' has been removed because its upstream is no longer available"; # Added 2026-10-26
   venera = throw "'venera' has been removed as it is unmaintained upstream"; # Added 2026-08-20
   venta = throw "'venta' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   ventoy-bin = throw "'ventoy-bin' has been renamed to/replaced by 'ventoy'"; # Converted to throw 2025-10-27
