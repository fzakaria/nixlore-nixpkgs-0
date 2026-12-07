From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] trailbase: simplify source fetching with fetchgit's postCheckout and default tag fetching
Date: Mon, 07 Dec 2026 02:03:13 +0000
Message-ID: <598553.patch.dcb1a15f011a@nixpkgs.nixlore.dev>
In-Reply-To: <598553@nixpkgs.nixlore.dev>
References: <598553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598553/commits/dcb1a15f011a163558d523b3bc1a3ba64ec274da
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The FOD hash changed due to the removal of submodules' .git directories.
---
 pkgs/by-name/tr/trailbase/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
index 6c93752ba725..1be87ae92f2d 100644
--- a/pkgs/by-name/tr/trailbase/package.nix
+++ b/pkgs/by-name/tr/trailbase/package.nix
@@ -37,13 +37,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "trailbaseio";
     repo = "trailbase";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cWaFuB2PQTTAee36bLjl/BBkPhh/y7kYEMu8zfjWDeA=";
+    hash = "sha256-CCVcmb+O7wd6NfTubeyCUKyyQqrHIcQqPXcFYlHIDPg=";
     fetchSubmodules = true;
-    fetchTags = true; # required for `git describe`. implies `leaveDotGit`
-    postFetch = ''
+    postCheckout = ''
       pushd $out
+      # fetchgit will fetch the given tag.
       git describe --tags --match=v* --long > describe.txt
-      rm -rf .git
       popd
     '';
   };
