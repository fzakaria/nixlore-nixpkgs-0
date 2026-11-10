From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixVersions.nix_2_35: 2.35.3 -> 2.35.5
Date: Tue, 10 Nov 2026 14:02:50 +0000
Message-ID: <586103.patch.d13f865db16d@nixpkgs.nixlore.dev>
In-Reply-To: <586103@nixpkgs.nixlore.dev>
References: <586103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586103/commits/d13f865db16de4d3ff676b63738944946705994b
X-GitHub-Login: philiptaron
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

(cherry picked from commit 8df2f8a7e8be139a033b27cac5eb471f04f9bffd)
---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 200cac3711e0..f2b1de0a46fd 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -213,14 +213,14 @@ lib.makeExtensible (
 
       nixComponents_2_35 =
         (nixDependencies.callPackage ./modular/packages.nix rec {
-          version = "2.35.3";
+          version = "2.35.5";
           inherit teams;
           otherSplices = generateSplicesForNixComponents "nixComponents_2_35";
           src = fetchFromGitHub {
             owner = "NixOS";
             repo = "nix";
             tag = version;
-            hash = "sha256-qtlx8ywd1qj2ToZTNBunXE7JUajLtw44ja3r7+d47D4=";
+            hash = "sha256-SDSmfEcnZjAf9pz1TPRyzETrWuWTetzwRXSdZLTGVLg=";
           };
         }).appendPatches
           [ ];
