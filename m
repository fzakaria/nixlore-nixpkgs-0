From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grub2: Replace passthru.tests.nixos-grub with attrset update
Date: Mon, 12 Oct 2026 18:20:05 +0000
Message-ID: <573302.patch.1164796de1cf@nixpkgs.nixlore.dev>
In-Reply-To: <573302@nixpkgs.nixlore.dev>
References: <573302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573302/commits/1164796de1cfcbe19367e9106f57d53f6fbebf20
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/pkgs/README.md` documents that to run a package's tests, one should ~ `nix-build -A PACKAGE.passthru.tests`.
`passthru.tests` is expected to be an attrset, and for "build it to run all tests" to work, any tests need to be
top-level attributes within `passthru.tests`.

`grub2.passthru.tests.nixos-grub` is set to `nixosTests.grub`, which is an attrset of derivations, which means that
simply building `grub2.passthru.tests` will not end up running any tests defined in `nixos-grub`.

Instead, take `nixosTests.grub`, prefix all the attrnames from it with "nixos-grub-", then update the "nixos-installer-"
tests into it.
---
 pkgs/by-name/gr/grub2/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
index 6ab78b82c4eb..b6843569ccfa 100644
--- a/pkgs/by-name/gr/grub2/package.nix
+++ b/pkgs/by-name/gr/grub2/package.nix
@@ -328,12 +328,15 @@ stdenv.mkDerivation rec {
     sed -i $out/lib/grub/*/modinfo.sh -e "/grub_target_cppflags=/ s|'.*'|' '|"
   '';
 
-  passthru.tests = {
-    nixos-grub = nixosTests.grub;
-    nixos-install-simple = nixosTests.installer.simple;
-    nixos-install-grub-uefi = nixosTests.installer.simpleUefiGrub;
-    nixos-install-grub-uefi-spec = nixosTests.installer.simpleUefiGrubSpecialisation;
-  };
+  passthru.tests =
+    lib.attrsets.mapAttrs' (
+      attrName: lib.attrsets.nameValuePair "nixos-grub-${attrName}"
+    ) nixosTests.grub
+    // {
+      nixos-install-simple = nixosTests.installer.simple;
+      nixos-install-grub-uefi = nixosTests.installer.simpleUefiGrub;
+      nixos-install-grub-uefi-spec = nixosTests.installer.simpleUefiGrubSpecialisation;
+    };
 
   meta = {
     description = "GNU GRUB, the Grand Unified Boot Loader";
