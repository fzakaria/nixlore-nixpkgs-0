From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python313Packages.extracode-7z: fix to work with `p7zip` to `_7zz` shim
Date: Tue, 12 Aug 2025 17:09:57 +0000
Message-ID: <433137.patch.b00950a821f9@nixpkgs.nixlore.dev>
In-Reply-To: <433137@nixpkgs.nixlore.dev>
References: <433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433137/commits/b00950a821f90a578da7966730c592d02357a328
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of removing `p7zip` we're symlinking to `7zz` within the `_7zz`
package. This new shim package doesn't have/need a `7z.so` file so it
doesn't need linking here either.
---
 pkgs/development/python-modules/extractcode/7z.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/extractcode/7z.nix b/pkgs/development/python-modules/extractcode/7z.nix
index e9e92e0564c8..3a10cff66d90 100644
--- a/pkgs/development/python-modules/extractcode/7z.nix
+++ b/pkgs/development/python-modules/extractcode/7z.nix
@@ -27,7 +27,6 @@ buildPythonPackage rec {
 
     rm 7z 7z.so
     ln -s ${p7zip}/bin/7z 7z
-    ln -s ${lib.getLib p7zip}/lib/p7zip/7z.so 7z.so
 
     popd
   '';
