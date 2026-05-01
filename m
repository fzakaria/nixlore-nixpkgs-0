From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: enable separateDebugInfo
Date: Fri, 01 May 2026 07:45:21 +0000
Message-ID: <515327.patch.b35b29faf00e@nixpkgs.nixlore.dev>
In-Reply-To: <515327@nixpkgs.nixlore.dev>
References: <515327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515327/commits/b35b29faf00e12cea3ffe0b0ed339cec131a4c4f
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A while back, I was getting pipewire and wireplumber crashes. Adds `seperateDebugInfo` so that debug symbols are made available to `nixseperatedebuginfod2`.
---
 pkgs/by-name/pi/pipewire/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
index 0bfd934ecb21..b2f5003a9010 100644
--- a/pkgs/by-name/pi/pipewire/package.nix
+++ b/pkgs/by-name/pi/pipewire/package.nix
@@ -117,6 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
   __structuredAttrs = true;
+  separateDebugInfo = true;
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
