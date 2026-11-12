From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] euro-office-desktopeditors: 9.3.5-2 -> 9.3.6
Date: Thu, 12 Nov 2026 09:12:42 +0000
Message-ID: <587074.patch.bf9d2002091f@nixpkgs.nixlore.dev>
In-Reply-To: <587074@nixpkgs.nixlore.dev>
References: <587074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587074/commits/bf9d2002091f5de6599f0c86983b659c0a096589
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/eu/euro-office-desktopeditors/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
index 0ef60445e2b1..5507441fe37a 100644
--- a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
+++ b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
@@ -80,12 +80,17 @@ let
     pulseaudio
   ];
 
+  # Regular releases are tagged `v<version>` and ship assets named
+  # `<version>-0`, while hotfix releases (e.g. `9.3.5-2`) already include the
+  # build number in both the tag and the asset name.
+  sourceVersion = version: if lib.hasInfix "-" version then version else "${version}-0";
+
   derivation = stdenv.mkDerivation (finalAttrs: {
     pname = "euro-office-desktopeditors";
-    version = "9.3.5-2";
+    version = "9.3.6";
     src = fetchurl {
-      url = "https://github.com/Euro-Office/DesktopEditors/releases/download/v${finalAttrs.version}/euro-office-euro-office_${finalAttrs.version}_amd64.deb";
-      hash = "sha256-0ekoe/uSePacpynl3z0d0mD1iiZy9Qai76ZKS7Al5aQ=";
+      url = "https://github.com/Euro-Office/DesktopEditors/releases/download/v${finalAttrs.version}/euro-office-euro-office_${sourceVersion finalAttrs.version}_amd64.deb";
+      hash = "sha256-+AWZ9ArJEoEEYBiLkWVoiwise+4zcl/2W7XOuXxay4E=";
     };
 
     unpackPhase = ''
