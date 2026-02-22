From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cc-wrapper: Pass -mabi when platform sets gcc.abi
Date: Sun, 22 Feb 2026 18:28:02 +0000
Message-ID: <493090.patch.c00fcf3c675a@nixpkgs.nixlore.dev>
In-Reply-To: <493090@nixpkgs.nixlore.dev>
References: <493090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493090/commits/c00fcf3c675aa5c8bb8b4ba31d2e3223202cb747
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 808fe5db2780..783e9c01f9da 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -331,6 +331,7 @@ let
       optional (
         targetPlatform ? gcc.cpu && !(targetPlatform.isDarwin && targetPlatform.isAarch64)
       ) "-mcpu=${targetPlatform.gcc.cpu}"
+    ++ optional (targetPlatform ? gcc.abi) "-mabi=${targetPlatform.gcc.abi}"
     ++
       # -mfloat-abi only matters on arm32 but we set it here
       # unconditionally just in case. If the abi specifically sets hard
