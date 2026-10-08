From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: fix builds without `undionly.kpxe` on x86*
Date: Thu, 08 Oct 2026 01:23:32 +0000
Message-ID: <571575.patch.1f376970cbf1@nixpkgs.nixlore.dev>
In-Reply-To: <571575@nixpkgs.nixlore.dev>
References: <571575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571575/commits/1f376970cbf183a813757adcc48cb95664a52c04
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7e847693fa75ff39d04f8680e07ba86c2fd26a59)
---
 pkgs/by-name/ip/ipxe/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index 2b1b5de07650..0c7ce00863f7 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -24,6 +24,7 @@ let
     assertOneOf
     attrNames
     concatStringsSep
+    elem
     escapeShellArgs
     flip
     last
@@ -161,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
       getTargets (from: to: if (isNull to) then "cp -v ${from} $out" else "cp -v ${from} $out/${to}")
     )}
   ''
-  + optionalString isx86 ''
+  + optionalString (elem "undionly.kpxe" binaries) ''
     # Some PXE constellations especially with dnsmasq are looking for the file with .0 ending
     # let's provide it as a symlink to be compatible in this case.
     ln -s undionly.kpxe $out/undionly.kpxe.0
