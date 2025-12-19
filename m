From: "Ethan P." <eth-p+git@hidden.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kdePackages.kwin-better-blur-dx-x11: init at 2.0.0
Date: Fri, 19 Dec 2025 21:38:48 +0000
Message-ID: <472520.patch.3beedc465382@nixpkgs.nixlore.dev>
In-Reply-To: <472520@nixpkgs.nixlore.dev>
References: <472520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472520/commits/3beedc465382f2e0eb6d4a2bf31112e576561f80
X-GitHub-Login: eth-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a variant of `kwin-better-blur-dx` that uses `kwin-x11`
instead of `kwin` as a build input.
---
 pkgs/kde/default.nix                                 |  3 +++
 pkgs/kde/third-party/kwin-better-blur-dx/default.nix | 12 +++++++++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 917af7018ef3..7ec079fd53cf 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -96,6 +96,9 @@ let
         koi = self.callPackage ./third-party/koi { };
         krohnkite = self.callPackage ./third-party/krohnkite { };
         kwin-better-blur-dx = self.callPackage ./third-party/kwin-better-blur-dx { };
+        kwin-better-blur-dx-x11 = self.callPackage ./third-party/kwin-better-blur-dx {
+          withKwinX11 = true;
+        };
         kzones = self.callPackage ./third-party/kzones { };
         wallpaper-engine-plugin = self.callPackage ./third-party/wallpaper-engine-plugin { };
       }
diff --git a/pkgs/kde/third-party/kwin-better-blur-dx/default.nix b/pkgs/kde/third-party/kwin-better-blur-dx/default.nix
index bcfc2edd1498..bbd71a400562 100644
--- a/pkgs/kde/third-party/kwin-better-blur-dx/default.nix
+++ b/pkgs/kde/third-party/kwin-better-blur-dx/default.nix
@@ -7,11 +7,14 @@
   cmake,
   extra-cmake-modules,
   kwin,
+  kwin-x11,
   qttools,
+
+  withKwinX11 ? false,
 }:
 
 stdenv.mkDerivation rec {
-  pname = "kwin-better-blur-dx";
+  pname = "kwin-better-blur-dx" + lib.optionalString withKwinX11 "-x11";
   version = "2.0.0";
 
   src = fetchFromGitHub {
@@ -28,9 +31,12 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    kwin
     qttools
-  ];
+  ]
+  ++ lib.optional withKwinX11 kwin-x11
+  ++ lib.optional (!withKwinX11) kwin;
+
+  cmakeFlags = lib.optional withKwinX11 "-DBETTERBLUR_X11=on";
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
