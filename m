From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixVersions.nix_2_35: 2.35.3 -> 2.35.5
Date: Sun, 08 Nov 2026 16:20:28 +0000
Message-ID: <584991.patch.8df2f8a7e8be@nixpkgs.nixlore.dev>
In-Reply-To: <584991@nixpkgs.nixlore.dev>
References: <584991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584991/commits/8df2f8a7e8be139a033b27cac5eb471f04f9bffd
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full changelog: https://github.com/NixOS/nix/compare/2.35.3...2.35.5

Most notable fixes include macOS seatbelt sandbox profile fixes to increase
the maximum closure size [1], lazy revCount comparison fixes [2], brotli decoding
DOS fix [3], non-readable root file system / intermediate path component fixes [4].

[1]: https://github.com/NixOS/nix/commit/78ec1e09f95e29081e1ff1d1b73cfec1dc5f7c84
[2]: https://github.com/NixOS/nix/pull/16779
[3]: https://github.com/NixOS/nix/pull/16669
[4]: https://github.com/NixOS/nix/commit/d25a6ef5723e891e6156d022c93ef23d5b142edc
---
 pkgs/tools/package-management/nix/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 132bf33c4d00..6ca9139ae6a0 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -161,7 +161,6 @@ let
   # which will include the backport, is packaged:
   #
   # - 2.34: https://github.com/NixOS/nix/pull/16607
-  # - 2.35: https://github.com/NixOS/nix/pull/16608
   windowsPatches = lib.optionals stdenv.hostPlatform.isWindows [
     (fetchpatch {
       name = "libutil-link-ntdll-on-windows.patch";
@@ -192,17 +191,17 @@ lib.makeExtensible (
 
       nixComponents_2_35 =
         (nixDependencies.callPackage ./modular/packages.nix rec {
-          version = "2.35.3";
+          version = "2.35.5";
           inherit teams;
           otherSplices = generateSplicesForNixComponents "nixComponents_2_35";
           src = removeFunctionalTests commonDisabledTests (fetchFromGitHub {
             owner = "NixOS";
             repo = "nix";
             tag = version;
-            hash = "sha256-qtlx8ywd1qj2ToZTNBunXE7JUajLtw44ja3r7+d47D4=";
+            hash = "sha256-SDSmfEcnZjAf9pz1TPRyzETrWuWTetzwRXSdZLTGVLg=";
           });
         }).appendPatches
-          windowsPatches;
+          [ ];
 
       nix_2_35 = addTests "nix_2_35" self.nixComponents_2_35.nix-everything;
 
