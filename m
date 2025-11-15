From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wireguard-go: download by version number instead of commit hash
Date: Sat, 15 Nov 2025 17:37:35 +0000
Message-ID: <461987.patch.f2067452ef66@nixpkgs.nixlore.dev>
In-Reply-To: <461987@nixpkgs.nixlore.dev>
References: <461987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461987/commits/f2067452ef669339e26512a130aa3a3899028c3f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b6811869fec275f59639e0f0351e009fde2b295)
---
 pkgs/by-name/wi/wireguard-go/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wi/wireguard-go/package.nix b/pkgs/by-name/wi/wireguard-go/package.nix
index d686cab9925b..cd8c2d331e3f 100644
--- a/pkgs/by-name/wi/wireguard-go/package.nix
+++ b/pkgs/by-name/wi/wireguard-go/package.nix
@@ -9,15 +9,15 @@
 buildGoModule (
   finalAttrs:
   let
-    rev = "f333402bd9cbe0f3eeb02507bd14e23d7d639280";
-    shortVer = "${finalAttrs.version} (${lib.substring 0 7 rev})";
+    version = "0.0.20250522";
+    shortVer = version;
   in
   {
     pname = "wireguard-go";
-    version = "0.0.20250522";
+    inherit version;
 
     src = fetchzip {
-      url = "https://git.zx2c4.com/wireguard-go/snapshot/wireguard-go-${rev}.tar.xz";
+      url = "https://git.zx2c4.com/wireguard-go/snapshot/wireguard-go-${version}.tar.xz";
       hash = "sha256-GRr8NKKb4SHd0WxmNL84eiofFHcauDDmSyNNrXermcA=";
     };
 
