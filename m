From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fldigi: fix darwin build
Date: Mon, 17 Nov 2025 12:35:50 +0000
Message-ID: <462566.patch.54abb520b51f@nixpkgs.nixlore.dev>
In-Reply-To: <462566@nixpkgs.nixlore.dev>
References: <462566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462566/commits/54abb520b51f04e033f0892845fbcf66c989c31a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/fldigi/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/fldigi/default.nix b/pkgs/applications/radio/fldigi/default.nix
index c5669ef5ba0c..99a47f15b7f2 100644
--- a/pkgs/applications/radio/fldigi/default.nix
+++ b/pkgs/applications/radio/fldigi/default.nix
@@ -45,7 +45,14 @@ stdenv.mkDerivation rec {
     udev
   ];
 
-  env.CXXFLAGS = lib.optionalString stdenv.cc.isClang "-std=c++14";
+  env.CXXFLAGS = lib.concatStringsSep " " (
+    lib.optionals stdenv.cc.isClang [
+      "-std=c++14"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "-Wno-error=unguarded-availability"
+    ]
+  );
 
   enableParallelBuilding = true;
 
