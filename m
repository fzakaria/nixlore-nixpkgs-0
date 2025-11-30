From: "naash" <dev@naa.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calligraplan: fix build for CMake 4
Date: Sun, 30 Nov 2025 01:52:56 +0000
Message-ID: <466453.patch.89d28f807da2@nixpkgs.nixlore.dev>
In-Reply-To: <466453@nixpkgs.nixlore.dev>
References: <466453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466453/commits/89d28f807da2347d69b007ffa347b69b9f2c8eb3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e72a6b3bc123a85d301792f71026dbdf06693f1)
---
 pkgs/by-name/ca/calligraplan/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ca/calligraplan/package.nix b/pkgs/by-name/ca/calligraplan/package.nix
index 89394f1c697d..0a6f049da2ad 100644
--- a/pkgs/by-name/ca/calligraplan/package.nix
+++ b/pkgs/by-name/ca/calligraplan/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   qt5,
   libsForQt5,
   cmake,
@@ -21,6 +22,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-szPdRxbzJ2+nmgp+1FwmKZwHEDV8EtbDW/3jsw4J6HI=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://invent.kde.org/office/calligraplan/-/commit/cdd85c895b487a8b3837bf8b864103997e0af544.patch";
+      hash = "sha256-IMoJvvszPuIdWedeU7PQw8ngYmMA7k//wXfT+mZQP88=";
+    })
+  ];
+
   buildInputs = [
     qt5.qtbase
     libsForQt5.kdbusaddons
