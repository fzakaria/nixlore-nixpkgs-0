From: "Jake Stanger" <mail@jstanger.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ironbar: fix keyboard module compilation
Date: Fri, 26 Sep 2025 08:15:50 +0000
Message-ID: <446271.patch.0078902b95b7@nixpkgs.nixlore.dev>
In-Reply-To: <446271@nixpkgs.nixlore.dev>
References: <446271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446271/commits/0078902b95b785cee5a06f09a23021f525a62097
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds missing `libinput` and `libevdev` dependencies
---
 pkgs/by-name/ir/ironbar/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
index 0c577e8e39cc..2cfbdadceb93 100644
--- a/pkgs/by-name/ir/ironbar/package.nix
+++ b/pkgs/by-name/ir/ironbar/package.nix
@@ -22,6 +22,8 @@
   luajit,
   luajitPackages,
   libpulseaudio,
+  libinput,
+  libevdev,
   features ? [ ],
   systemd,
 }:
@@ -58,7 +60,11 @@ rustPlatform.buildRustPackage rec {
   ++ lib.optionals (hasFeature "http") [ openssl ]
   ++ lib.optionals (hasFeature "volume") [ libpulseaudio ]
   ++ lib.optionals (hasFeature "cairo") [ luajit ]
-  ++ lib.optionals (hasFeature "tray") [ libdbusmenu-gtk3 ];
+  ++ lib.optionals (hasFeature "tray") [ libdbusmenu-gtk3 ]
+  ++ lib.optionals (hasFeature "keyboard") [
+       libinput
+       libevdev
+  ];
 
   nativeBuildInputs = [
     pkg-config
