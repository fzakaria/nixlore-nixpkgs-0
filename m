From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: fix builds without `undionly.kpxe` on x86*
Date: Wed, 07 Oct 2026 14:58:48 +0000
Message-ID: <571356.patch.7e847693fa75@nixpkgs.nixlore.dev>
In-Reply-To: <571356@nixpkgs.nixlore.dev>
References: <571356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571356/commits/7e847693fa75ff39d04f8680e07ba86c2fd26a59
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index c5ba8007293c..4d614d1b019c 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -25,6 +25,7 @@ let
     assertOneOf
     attrNames
     concatStringsSep
+    elem
     escapeShellArgs
     flip
     last
@@ -187,7 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
       getTargets (from: to: if (isNull to) then "cp -v ${from} $out" else "cp -v ${from} $out/${to}")
     )}
   ''
-  + optionalString isx86 ''
+  + optionalString (elem "undionly.kpxe" binaries) ''
     # Some PXE constellations especially with dnsmasq are looking for the file with .0 ending
     # let's provide it as a symlink to be compatible in this case.
     ln -s undionly.kpxe $out/undionly.kpxe.0
