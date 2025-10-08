From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] cm256cc: 1.1.0 -> 1.1.2
Date: Wed, 08 Oct 2025 11:05:16 +0000
Message-ID: <449871.patch.eb47c437d1ab@nixpkgs.nixlore.dev>
In-Reply-To: <449871@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871/commits/eb47c437d1ab8330608fb654bbaf307ac2e11346
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cm256cc/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/cm/cm256cc/package.nix b/pkgs/by-name/cm/cm256cc/package.nix
index a608a421eda1..476d6245f1d6 100644
--- a/pkgs/by-name/cm/cm256cc/package.nix
+++ b/pkgs/by-name/cm/cm256cc/package.nix
@@ -2,32 +2,21 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   boost,
 }:
 
 stdenv.mkDerivation rec {
   pname = "cm256cc";
-  version = "1.1.0";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "f4exb";
     repo = "cm256cc";
     rev = "v${version}";
-    sha256 = "sha256-T7ZUVVYGdzAialse//MoqWCVNBpbZvzWMAKc0cw7O9k=";
+    hash = "sha256-sAbc8yieGolV8lowiwFBVsd1HNYl1oxJwIw1kc3iI3U=";
   };
 
-  patches = [
-    # Pull fix pending upstream inclusion for gcc-13 support:
-    #   https://github.com/f4exb/cm256cc/pull/18
-    (fetchpatch {
-      name = "gcc-13.patch";
-      url = "https://github.com/f4exb/cm256cc/commit/a7f142bcdae8be1c646d67176ba0ba0f7e8dcd68.patch";
-      hash = "sha256-J7bm44sqnGsdPhJxQrE8LDxZ6tkTzLslHQnnKmtgrtM=";
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
   buildInputs = [ boost ];
 
