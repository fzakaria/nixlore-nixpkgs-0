From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: components system -> stdenv.hostPlatform.system
Date: Thu, 13 Nov 2025 04:19:59 +0000
Message-ID: <461143.patch.bb228f39298b@nixpkgs.nixlore.dev>
In-Reply-To: <461143@nixpkgs.nixlore.dev>
References: <461143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461143/commits/bb228f39298be61fb5d86bb7a5f3165807aae210
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-cloud-sdk/components.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/components.nix b/pkgs/by-name/go/google-cloud-sdk/components.nix
index b603f3492452..0362f8ca667c 100644
--- a/pkgs/by-name/go/google-cloud-sdk/components.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/components.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  system,
   snapshotPath,
   autoPatchelfHook,
   python3,
@@ -125,7 +124,7 @@ let
     };
 
   # Filter out dependencies not supported by current system
-  filterForSystem = builtins.filter (drv: builtins.elem system drv.meta.platforms);
+  filterForSystem = builtins.filter (drv: lib.meta.availableOn stdenv.hostPlatform drv);
 
   # Make a google-cloud-sdk component
   mkComponent =
