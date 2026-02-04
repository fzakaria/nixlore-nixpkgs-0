From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] zmkBATx: fix build by using simpleBluez 0.7.3
Date: Wed, 04 Feb 2026 10:22:53 +0000
Message-ID: <486879.patch.755ef5b7efa0@nixpkgs.nixlore.dev>
In-Reply-To: <486879@nixpkgs.nixlore.dev>
References: <486879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486879/commits/755ef5b7efa0b0fbab3954b194ba1d3205b04c43
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zm/zmkBATx/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zm/zmkBATx/package.nix b/pkgs/by-name/zm/zmkBATx/package.nix
index d600789f71b9..c715bc24d0d5 100644
--- a/pkgs/by-name/zm/zmkBATx/package.nix
+++ b/pkgs/by-name/zm/zmkBATx/package.nix
@@ -8,6 +8,18 @@
   simpleBluez,
   simpledbus,
 }:
+let
+  # zmkBATx is incompatible against the new ABI
+  simpleBluez' = simpleBluez.overrideAttrs rec {
+    version = "0.7.3";
+    src = fetchFromGitHub {
+      owner = "OpenBluetoothToolbox";
+      repo = "SimpleBLE";
+      rev = "v${version}";
+      hash = "sha256-CPBdPnBeQ0c3VjSX0Op6nCHF3w0MdXGULbk1aavr+LM=";
+    };
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zmkBATx";
 
@@ -30,8 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
     qt6.qtconnectivity
     dbus.lib
-    simpleBluez
     simpledbus
+    simpleBluez'
   ];
 
   postPatch = ''
