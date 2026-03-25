From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rrootage: fix for GCC 15
Date: Wed, 25 Mar 2026 17:33:43 +0000
Message-ID: <503446.patch.6914adb9e877@nixpkgs.nixlore.dev>
In-Reply-To: <503446@nixpkgs.nixlore.dev>
References: <503446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503446/commits/6914adb9e877e446f42ac65b5586311d1e0da77b
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rr/rrootage/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rr/rrootage/package.nix b/pkgs/by-name/rr/rrootage/package.nix
index 40c534c7b82d..5adfb52ebd76 100644
--- a/pkgs/by-name/rr/rrootage/package.nix
+++ b/pkgs/by-name/rr/rrootage/package.nix
@@ -12,7 +12,7 @@
 
 let
   version = "0.23a";
-  debianRevision = "12";
+  debianRevision = "16";
   debianPatch =
     patchname: hash:
     fetchpatch {
@@ -41,6 +41,7 @@ stdenv.mkDerivation {
     (debianPatch "08_windowed_mode" "sha256-QyzwHMyl9TMArq1aJ3YXEbniksGz7Ua+pvHZQsgj3U4=")
     (debianPatch "09_rootage_make_highres_default" "sha256-VwigGUdGWP8d4Lv06dbERlXmvBosxbYrrhLRTIpGH/8=")
     (debianPatch "10_deg_out_of_range" "sha256-UDGCV4epCDzKGd5w7CuChn8lGf52tp6kemHTTL4yJ/M=")
+    (debianPatch "11_gcc_15" "sha256-CQSZh+7u8yocn7hn18u9FCFHARhuGeY3YDR13vNPW+A=")
   ];
 
   postPatch = ''
