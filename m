From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icon-lang: unstable-2020-02-05 -> 9.5.25a
Date: Thu, 07 May 2026 08:30:30 +0000
Message-ID: <517590.patch.8b16de2c6159@nixpkgs.nixlore.dev>
In-Reply-To: <517590@nixpkgs.nixlore.dev>
References: <517590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517590/commits/8b16de2c6159b996eb381d99a762bfcc5d3696e0
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icon-lang/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ic/icon-lang/package.nix b/pkgs/by-name/ic/icon-lang/package.nix
index 97fb6773e4d9..ea4338056889 100644
--- a/pkgs/by-name/ic/icon-lang/package.nix
+++ b/pkgs/by-name/ic/icon-lang/package.nix
@@ -3,22 +3,24 @@
   stdenv,
   fetchFromGitHub,
   libx11,
+  libxpm,
   libxt,
   withGraphics ? true,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "icon-lang";
-  version = "unstable-2020-02-05";
+  version = "9.5.25a";
   src = fetchFromGitHub {
     owner = "gtownsend";
     repo = "icon";
-    rev = "829cff33de4a21546fb269de3ef5acd7b4f0c0c7";
-    sha256 = "1lj2f13pbaajcy4v3744bz46rghhw5sv4dwwfnzhsllbj5gnjsv2";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-COXB03j5keTaRP/ggOU4065NFk3bmK5NTSet4CBGFSM=";
   };
 
   buildInputs = lib.optionals withGraphics [
     libx11
+    libxpm
     libxt
   ];
 
@@ -57,4 +59,4 @@ stdenv.mkDerivation {
     license = lib.licenses.publicDomain;
     homepage = "https://www.cs.arizona.edu/icon/";
   };
-}
+})
