From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.sigtool: modernize
Date: Sun, 19 Jul 2026 03:10:16 +0000
Message-ID: <543400.patch.1799d22f7d55@nixpkgs.nixlore.dev>
In-Reply-To: <543400@nixpkgs.nixlore.dev>
References: <543400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543400/commits/1799d22f7d55e1aa2117ee479cb5c70bd34e4a6c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/os-specific/darwin/by-name/si/sigtool/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix b/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix
index d565bd4fb8c8..1834d5de3fa6 100644
--- a/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix
+++ b/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix
@@ -6,15 +6,15 @@
   openssl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sigtool";
   version = "0.1.3";
 
   src = fetchFromGitHub {
     owner = "thefloweringash";
     repo = "sigtool";
-    rev = "v${version}";
-    sha256 = "sha256-K3VSFaqcZEomF7kROJz+AwxdW1MmxxEFDaRnWnzcw54=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-K3VSFaqcZEomF7kROJz+AwxdW1MmxxEFDaRnWnzcw54=";
   };
 
   patches = [
@@ -34,4 +34,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     mainProgram = "sigtool";
   };
-}
+})
