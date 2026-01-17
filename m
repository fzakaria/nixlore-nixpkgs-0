From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colobot: fix build with gcc 15
Date: Sat, 17 Jan 2026 08:04:44 +0000
Message-ID: <480942.patch.188408f2c863@nixpkgs.nixlore.dev>
In-Reply-To: <480942@nixpkgs.nixlore.dev>
References: <480942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480942/commits/188408f2c863a8b2e5b4eeb83efd92977847d5fd
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/NixOS/nixpkgs/issues/475479
Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/co/colobot/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/co/colobot/package.nix b/pkgs/by-name/co/colobot/package.nix
index 48614012bea0..41c95d105890 100644
--- a/pkgs/by-name/co/colobot/package.nix
+++ b/pkgs/by-name/co/colobot/package.nix
@@ -19,6 +19,7 @@
   doxygen,
   python3,
   callPackage,
+  fetchpatch,
 }:
 
 let
@@ -37,6 +38,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-QhNHtAG+hKq7qJhKWCJcP4ejm5YDOU8pyYtitJppVlU=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/colobot/colobot/commit/1561854b03500d39955c66971c9c98de1937d7e6.patch";
+      relative = "colobot-app/src";
+      extraPrefix = "src/app/";
+      hash = "sha256-TVd/TsmFb1qQILUJr6E1zdFl/bQkREYKC/cm2I3M/iw=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     xmlstarlet
