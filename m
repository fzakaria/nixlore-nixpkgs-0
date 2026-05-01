From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireplumber: enable separateDebugInfo
Date: Fri, 01 May 2026 07:48:03 +0000
Message-ID: <515329.patch.e3687ba49d89@nixpkgs.nixlore.dev>
In-Reply-To: <515329@nixpkgs.nixlore.dev>
References: <515329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515329/commits/e3687ba49d899d576f52cb565fd447e5c64231f0
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A while back, I was getting pipewire and wireplumber crashes. Adds seperateDebugInfo so that debug symbols are made available to nixseperatedebuginfod2.
---
 pkgs/by-name/wi/wireplumber/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wi/wireplumber/package.nix b/pkgs/by-name/wi/wireplumber/package.nix
index 9e2421cdb114..3eadcd1f53fc 100644
--- a/pkgs/by-name/wi/wireplumber/package.nix
+++ b/pkgs/by-name/wi/wireplumber/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
   __structuredAttrs = true;
+  separateDebugInfo = true;
 
   nativeBuildInputs = [
     meson
