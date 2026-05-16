From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-docs: mark as linux only
Date: Sat, 16 May 2026 10:57:56 +0000
Message-ID: <520840.patch.a7e40a174b12@nixpkgs.nixlore.dev>
In-Reply-To: <520840@nixpkgs.nixlore.dev>
References: <520840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520840/commits/a7e40a174b121b1fbba6e47a064d9ea9400e7876
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/328963970

Breaks the build and to my knowledge none of the maintainers / users
will have the bandwidth to debug Darwin issues, so making this state
explicit.
---
 pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix | 2 +-
 pkgs/by-name/la/lasuite-docs-frontend/package.nix             | 2 +-
 pkgs/by-name/la/lasuite-docs/package.nix                      | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
index 2cfc05c5b251..5e16542be6a8 100644
--- a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
@@ -64,6 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
       soyouzpanda
       ma27
     ];
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/la/lasuite-docs-frontend/package.nix b/pkgs/by-name/la/lasuite-docs-frontend/package.nix
index f4559db67265..8ad50e89bbe5 100644
--- a/pkgs/by-name/la/lasuite-docs-frontend/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-frontend/package.nix
@@ -55,6 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
       soyouzpanda
       ma27
     ];
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index 024b16dd7fb0..39f940778262 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -181,6 +181,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       ma27
     ];
     mainProgram = "docs";
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux;
   };
 })
