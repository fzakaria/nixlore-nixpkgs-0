From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wifi-password: drop
Date: Fri, 29 Aug 2025 07:42:21 +0000
Message-ID: <438156.patch.9dd1ed3b6b9d@nixpkgs.nixlore.dev>
In-Reply-To: <438156@nixpkgs.nixlore.dev>
References: <438156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438156/commits/9dd1ed3b6b9d3b14bb1c92238b65ab8edeb6b3c6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream project has not been updated for 9 years, and some features no longer work. https://github.com/rauchg/wifi-password/issues/34
---
 pkgs/by-name/wi/wifi-password/package.nix | 30 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/wi/wifi-password/package.nix

diff --git a/pkgs/by-name/wi/wifi-password/package.nix b/pkgs/by-name/wi/wifi-password/package.nix
deleted file mode 100644
index 709261f4ce9a..000000000000
--- a/pkgs/by-name/wi/wifi-password/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation rec {
-  version = "0.1.0";
-  pname = "wifi-password";
-
-  src = fetchFromGitHub {
-    owner = "rauchg";
-    repo = "wifi-password";
-    rev = version;
-    sha256 = "0sfvb40h7rz9jzp4l9iji3jg80paklqsbmnk5h7ipsv2xbsplp64";
-  };
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp wifi-password.sh $out/bin/wifi-password
-  '';
-
-  meta = {
-    homepage = "https://github.com/rauchg/wifi-password";
-    description = "Get the password of the wifi you're on";
-    platforms = lib.platforms.darwin;
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.nikitavoloboev ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 58e7cf890438..849f719ca53d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2432,6 +2432,7 @@ mapAliases {
   webmetro = throw "'webmetro' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   wg-bond = throw "'wg-bond' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   whatsapp-for-linux = wasistlos; # Added 2025-01-30
+  wifi-password = throw "'wifi-password' has been removed as it was unmaintained upstream"; # Added 2025-08-29
   wineWayland = wine-wayland;
   winhelpcgi = throw "'winhelpcgi' has been removed as it was unmaintained upstream and broken with GCC 14"; # Added 2025-06-14
   win-virtio = virtio-win; # Added 2023-10-17
