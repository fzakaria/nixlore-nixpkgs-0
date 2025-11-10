From: "flurie" <alex@flurie.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ausweiskopie: fix on darwin
Date: Mon, 10 Nov 2025 04:38:26 +0000
Message-ID: <460250.patch.ff94f2421fce@nixpkgs.nixlore.dev>
In-Reply-To: <460250@nixpkgs.nixlore.dev>
References: <460250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460250/commits/ff94f2421fce3ef9d2a48c56591bb6f5d03ce04c
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/ausweiskopie/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/ausweiskopie/package.nix b/pkgs/by-name/au/ausweiskopie/package.nix
index 5a9a266dc1b4..fc2f923bea1e 100644
--- a/pkgs/by-name/au/ausweiskopie/package.nix
+++ b/pkgs/by-name/au/ausweiskopie/package.nix
@@ -5,7 +5,6 @@
   python3Packages,
   makeDesktopItem,
   copyDesktopItems,
-  desktopToDarwinBundle,
   enableModern ? true,
 }:
 
@@ -21,10 +20,9 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-axy/cI5n2uvMKZ2Fkb0seFMRBKv6rpU01kgKSiQ10jE=";
   };
 
-  nativeBuildInputs = [
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     copyDesktopItems
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
+  ];
 
   build-system = with python3Packages; [
     setuptools
