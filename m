From: "Alessandro Di Federico" <ale.nix@clearmind.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] uclibc-ng: use V=1 for verbose builds
Date: Wed, 05 Nov 2025 20:43:13 +0000
Message-ID: <458935.patch.0ab2e38e1126@nixpkgs.nixlore.dev>
In-Reply-To: <458935@nixpkgs.nixlore.dev>
References: <458935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458935/commits/0ab2e38e112682b849bddb00af0441c89e5ce7a7
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VERBOSE=1 is no (longer?) used by uclibc.
---
 pkgs/by-name/uc/uclibc-ng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
index ba87265142b7..b95f901738cf 100644
--- a/pkgs/by-name/uc/uclibc-ng/package.nix
+++ b/pkgs/by-name/uc/uclibc-ng/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [
     "ARCH=${stdenv.hostPlatform.linuxArch}"
     "TARGET_ARCH=${stdenv.hostPlatform.linuxArch}"
-    "VERBOSE=1"
+    "V=1"
   ]
   ++ lib.optionals isCross [
     "CROSS=${stdenv.cc.targetPrefix}"
