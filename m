From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.virtkey: drop
Date: Sun, 12 Oct 2025 12:13:21 +0000
Message-ID: <451320.patch.3e14a9b90ac4@nixpkgs.nixlore.dev>
In-Reply-To: <451320@nixpkgs.nixlore.dev>
References: <451320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451320/commits/3e14a9b90ac4c4158cbb192b39c577dc7b5b1fa2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/virtkey/default.nix        | 47 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/virtkey/default.nix

diff --git a/pkgs/development/python-modules/virtkey/default.nix b/pkgs/development/python-modules/virtkey/default.nix
deleted file mode 100644
index 89d15ad66c30..000000000000
--- a/pkgs/development/python-modules/virtkey/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildPythonPackage,
-  fetchurl,
-  pkg-config,
-  gtk2,
-  libX11,
-  libXtst,
-  libXi,
-  libxkbfile,
-  xorgproto,
-}:
-
-let
-  majorVersion = "0.63";
-  minorVersion = "0";
-in
-buildPythonPackage rec {
-  pname = "virtkey";
-  version = "${majorVersion}.${minorVersion}";
-  format = "setuptools";
-
-  src = fetchurl {
-    url = "https://launchpad.net/virtkey/${majorVersion}/${version}/+download/virtkey-${version}.tar.gz";
-    sha256 = "0hd99hrxn6bh3rxcrdnad5cqjsphrn1s6fzx91q07d44k6cg6qcr";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    gtk2
-    libX11
-    libXtst
-    libXi
-    libxkbfile
-    xorgproto
-  ];
-
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Extension to emulate keypresses and to get the layout information from the X server";
-    homepage = "https://launchpad.net/virtkey";
-    license = licenses.gpl3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1a09ca02c33f..bead703c539d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2738,6 +2738,7 @@ mapAliases {
   viper4linux-gui = throw "'viper4linux-gui' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
   viper4linux = throw "'viper4linux' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
   virt-manager-qt = throw "'virt-manager-qt' has been dropped as it depends on KDE Gear 5, and is unmaintained"; # Added 2025-08-20
+  virtkey = throw "'virtkey' has been removed, as it was unmaintained, abandoned upstream, and relied on gtk2."; # Added 2025-10-12
   virtscreen = throw "'virtscreen' has been removed, as it was broken and unmaintained"; # Added 2024-10-17
   vistafonts = vista-fonts; # Added 2025-02-03
   vistafonts-chs = vista-fonts-chs; # Added 2025-02-03
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de7b3d5070c4..1a61be6e913c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19819,8 +19819,6 @@ self: super: with self; {
 
   virt-firmware = callPackage ../development/python-modules/virt-firmware { };
 
-  virtkey = callPackage ../development/python-modules/virtkey { };
-
   virtual-glob = callPackage ../development/python-modules/virtual-glob { };
 
   virtualenv = callPackage ../development/python-modules/virtualenv { };
