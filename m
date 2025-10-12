From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wownero: fix build with cmake4
Date: Sun, 12 Oct 2025 13:50:42 +0000
Message-ID: <451350.patch.98b06d67eb49@nixpkgs.nixlore.dev>
In-Reply-To: <451350@nixpkgs.nixlore.dev>
References: <451350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451350/commits/98b06d67eb499689115327908d37bac3d8bb620f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wownero/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/wo/wownero/package.nix b/pkgs/by-name/wo/wownero/package.nix
index a35b9147e956..acc584adde11 100644
--- a/pkgs/by-name/wo/wownero/package.nix
+++ b/pkgs/by-name/wo/wownero/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchFromGitea,
+  fetchpatch,
   cmake,
   python3,
   boost186,
@@ -54,6 +55,14 @@ stdenv.mkDerivation rec {
     "-Wno-error=int-conversion"
   ];
 
+  patches = [
+    # build: set cmake_minimum_required(VERSION 3.5) consistently
+    (fetchpatch {
+      url = "https://codeberg.org/wownero/wownero/commit/0d0a656618e396de7ff60368dde708ad9d45f866.patch";
+      hash = "sha256-xnpEZxWg5YzOhDIWZjNyXH8GBdK7c2rxL9DewPKghIg=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     python3
