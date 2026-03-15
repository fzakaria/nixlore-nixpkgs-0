From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] linux-firmware: 20260221 -> 20260309
Date: Sun, 15 Mar 2026 17:04:28 +0000
Message-ID: <500139.patch.78173555c5d1@nixpkgs.nixlore.dev>
In-Reply-To: <500139@nixpkgs.nixlore.dev>
References: <500139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500139/commits/78173555c5d16bee8ab97ce9ef1d257d5657b442
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f1dbfe56a89358947b097b64bba3dc83dd2006c9)
---
 pkgs/by-name/li/linux-firmware/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/linux-firmware/package.nix b/pkgs/by-name/li/linux-firmware/package.nix
index da540ba5d41d..cd1a2c2d1994 100644
--- a/pkgs/by-name/li/linux-firmware/package.nix
+++ b/pkgs/by-name/li/linux-firmware/package.nix
@@ -23,24 +23,15 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "linux-firmware";
-  version = "20260221";
+  version = "20260309";
 
   src = fetchFromGitLab {
     owner = "kernel-firmware";
     repo = "linux-firmware";
     tag = version;
-    hash = "sha256-QHoS9+WS9IjRVhTJEFF/X8+4ZKjKwpJAvf7EqsV+qEY=";
+    hash = "sha256-IG7RN7m+VwFkdGRNv2FZSLumlo0FT47PBE16o8Xahxg=";
   };
 
-  patches = [
-    # amdnpu: Restore old NPU firmware for compatibility
-    # https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/935
-    (fetchpatch {
-      url = "https://gitlab.com/kernel-firmware/linux-firmware/-/commit/58cf579b98c0c4878deeda1acb5db70e699875b5.patch";
-      hash = "sha256-2UO9CxGM2Asb/fRAST4zRlMBSVjM+N/87NzSkSoQrQ0=";
-    })
-  ];
-
   postUnpack = ''
     patchShebangs .
   '';
