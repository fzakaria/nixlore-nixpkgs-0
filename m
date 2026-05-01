From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcpuid: enable building on ARM
Date: Fri, 01 May 2026 04:46:57 +0000
Message-ID: <515294.patch.cd9b05e26ccb@nixpkgs.nixlore.dev>
In-Reply-To: <515294@nixpkgs.nixlore.dev>
References: <515294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515294/commits/cd9b05e26ccb84b8e09961662f426d7d45339151
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream supports both aarch32 and aarch64, only tested on aa64.
---
 pkgs/by-name/li/libcpuid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcpuid/package.nix b/pkgs/by-name/li/libcpuid/package.nix
index fc6be2e81b14..152ffeddfae7 100644
--- a/pkgs/by-name/li/libcpuid/package.nix
+++ b/pkgs/by-name/li/libcpuid/package.nix
@@ -25,12 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://libcpuid.sourceforge.net/";
-    description = "Small C library for x86 CPU detection and feature extraction";
+    description = "Small C library for CPU detection and feature extraction";
     mainProgram = "cpuid_tool";
     changelog = "https://raw.githubusercontent.com/anrieff/libcpuid/master/ChangeLog";
     license = lib.licenses.bsd2;
     maintainers = [
     ];
-    platforms = lib.platforms.x86;
+    platforms = lib.platforms.x86 ++ lib.platforms.arm ++ lib.platforms.aarch64;
   };
 })
