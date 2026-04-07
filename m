From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qradiolink: 0.9.1-3 -> 0.10.2-1
Date: Tue, 07 Apr 2026 04:34:17 +0000
Message-ID: <507479.patch.02f91c884a73@nixpkgs.nixlore.dev>
In-Reply-To: <507479@nixpkgs.nixlore.dev>
References: <507479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507479/commits/02f91c884a7395eb940d6107b82b0240523b9038
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qradiolink/package.nix | 22 ++++------------------
 1 file changed, 4 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/qr/qradiolink/package.nix b/pkgs/by-name/qr/qradiolink/package.nix
index 5294232fe854..8849739115e6 100644
--- a/pkgs/by-name/qr/qradiolink/package.nix
+++ b/pkgs/by-name/qr/qradiolink/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
-  fetchFromGitHub,
-  fetchpatch,
+  fetchFromCodeberg,
   libpulseaudio,
   libconfig,
   pkg-config,
@@ -28,28 +27,15 @@
 
 gnuradio.pkgs.mkDerivation rec {
   pname = "qradiolink";
-  version = "0.9.1-3";
+  version = "0.10.2-1";
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "qradiolink";
     repo = "qradiolink";
     tag = version;
-    hash = "sha256-0inXfeOSVmJYtNhD6WBExjT43STfBjePomKILxoHO6Q=";
+    hash = "sha256-pouOFi0w5QW3Wn6C5k+JB5wO+tX79rD+SshH+OitsDw=";
   };
 
-  patches = [
-    # dmr: add explicit cstdint import
-    (fetchpatch {
-      url = "https://github.com/qradiolink/qradiolink/pull/131/commits/bdd3b47708edf42b281fb9e5507d356d475f3df9.patch";
-      hash = "sha256-Uoi8/IK8yBmfPL7RAkCGuyHdcdJZ+YMxccviY7Z+hXs=";
-    })
-    # qmake: find protobuf via pkg-config
-    (fetchpatch {
-      url = "https://github.com/qradiolink/qradiolink/pull/132/commits/cd3e4bc188a60bc85693fe3de4540c48f325deb4.patch";
-      hash = "sha256-ufSStm0pyDkCUIx0SjVVHZhA4gW7Ip6PiexPg34DsCo=";
-    })
-  ];
-
   preBuild = ''
     cd src/ext
     protoc --cpp_out=. Mumble.proto
