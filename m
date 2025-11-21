From: "vytskalt" <vytskalt@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickjs: fix cross compilation
Date: Fri, 21 Nov 2025 23:21:32 +0000
Message-ID: <463874.patch.4cb9036c4c37@nixpkgs.nixlore.dev>
In-Reply-To: <463874@nixpkgs.nixlore.dev>
References: <463874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463874/commits/4cb9036c4c37560b2c735984b304791dbc0bf941
X-GitHub-Login: vytskalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickjs/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quickjs/package.nix b/pkgs/by-name/qu/quickjs/package.nix
index c687be6be8a2..41e949c8c5bb 100644
--- a/pkgs/by-name/qu/quickjs/package.nix
+++ b/pkgs/by-name/qu/quickjs/package.nix
@@ -24,7 +24,11 @@ stdenv.mkDerivation (finalAttrs: {
     texinfo
   ];
 
-  makeFlags = [ "PREFIX=$(out)" ];
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "AR=${stdenv.cc.targetPrefix}ar"
+    "PREFIX=$(out)"
+  ];
 
   doInstallCheck = true;
 
