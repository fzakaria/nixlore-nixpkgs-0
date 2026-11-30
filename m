From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjpeg_turbo: Include nasm only when targeting x86 arch
Date: Mon, 30 Nov 2026 17:30:13 +0000
Message-ID: <595680.patch.68caa1515473@nixpkgs.nixlore.dev>
In-Reply-To: <595680@nixpkgs.nixlore.dev>
References: <595680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595680/commits/68caa151547372e20d4bbeeda450e69547b0f960
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NASM is an x86-targeting assembler. diffoscopeMinimal on aarch64-linux found no difference in the build results between it
being available vs unavailable.
---
 pkgs/by-name/li/libjpeg_turbo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libjpeg_turbo/package.nix b/pkgs/by-name/li/libjpeg_turbo/package.nix
index 4895de026d18..a360c5f1dc67 100644
--- a/pkgs/by-name/li/libjpeg_turbo/package.nix
+++ b/pkgs/by-name/li/libjpeg_turbo/package.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86 [
     nasm
   ]
   ++ lib.optionals enableJava [
