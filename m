From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-firmware: build native cc for 32-bit ARM hosts
Date: Sat, 17 Oct 2026 02:25:44 +0000
Message-ID: <575089.patch.766dd3da799a@nixpkgs.nixlore.dev>
In-Reply-To: <575089@nixpkgs.nixlore.dev>
References: <575089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575089/commits/766dd3da799a31a4afbeae37576fb54cd07462a0
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-firmware/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alsa-firmware/package.nix b/pkgs/by-name/al/alsa-firmware/package.nix
index 140cb3bcd765..7b2ceb54fde1 100644
--- a/pkgs/by-name/al/alsa-firmware/package.nix
+++ b/pkgs/by-name/al/alsa-firmware/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   depsBuildBuild = lib.optional (
     stdenv.buildPlatform != stdenv.hostPlatform
-    || stdenv.hostPlatform.isAarch64
+    || stdenv.hostPlatform.isAarch
     || stdenv.hostPlatform.isLoongArch64
     || stdenv.hostPlatform.isRiscV64
   ) buildPackages.stdenv.cc;
