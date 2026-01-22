From: "fomichevmi" <59839128+fomichevmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parted: fix c23.patch location
Date: Thu, 22 Jan 2026 15:53:54 +0000
Message-ID: <482726.patch.cc3339d2cac4@nixpkgs.nixlore.dev>
In-Reply-To: <482726@nixpkgs.nixlore.dev>
References: <482726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482726/commits/cc3339d2cac4b7782b135c31ef1a511015665195
X-GitHub-Login: fomichevmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When rebuilds on a custom cache builder fails due to git.savannah.gnu.org inaccessibility. Using more stable location instead
---
 pkgs/by-name/pa/parted/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/parted/package.nix b/pkgs/by-name/pa/parted/package.nix
index c1c3c4fbaa80..ed351e6d20cd 100644
--- a/pkgs/by-name/pa/parted/package.nix
+++ b/pkgs/by-name/pa/parted/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     # Fix the build against C23 compilers (like gcc-15):
     (fetchpatch {
       name = "c23.patch";
-      url = "https://git.savannah.gnu.org/gitweb/?p=parted.git;a=patch;h=16343bda6ce0d41edf43f8dac368db3bbb63d271";
+      url = "https://cgit.git.savannah.gnu.org/cgit/parted.git/patch/?id=16343bda6ce0d41edf43f8dac368db3bbb63d271";
       hash = "sha256-8FgnwMrzMHPZNU+b/mRHCSu8sn6H7GhVLIhMUel40Hk=";
     })
   ];
