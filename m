From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] gn: src: count revisions without git describe
Date: Mon, 07 Dec 2026 02:00:09 +0000
Message-ID: <598551.patch.05282b022b0a@nixpkgs.nixlore.dev>
In-Reply-To: <598551@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551/commits/05282b022b0a5ee60149786e4af626d44fc5fc23
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gn/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index c9a93164e956..304a108bde5a 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -27,19 +27,18 @@ stdenv.mkDerivation {
     inherit rev hash;
     leaveDotGit = false;
     deepClone = true;
-    # deepClone used to imply fetchTags in nix-prefetch-git (fetchgit)'s implementation.
-    # Such behaviour was dropped when leaveDotGit == false following the introduction of postCheckout.
-    # `git describe` need tags when the tag is not specified,
-    # so set manually.
-    # TODO(@ShamrockLee): Count the revision without `git describe` and disable fetchTags.
-    fetchTags = true;
     postCheckout = ''
       pushd "$out"
       mkdir .nix-files
       git rev-parse --short=12 HEAD > .nix-files/REV_SHORT
-      git describe --match initial-commit | cut -d- -f3 > .nix-files/REV_NUM
+      # Resemble the upstream-provided `git describe` command:
+      #   git describe --match initial-commit | cut -d- -f3
+      # by counting revisions to avoid the non-reproducible `fetchTags = true`.
+      # Subtract by one to exclude initial-commit.
+      # See the function `GenerateLastCommitPosition()` in the source file `build/gen.py`.
+      revCount=$(git rev-list --count HEAD)
+      echo "$((revCount-1))" > .nix-files/REV_NUM
       cat .nix-files/REV_NUM
-      rm -rf .git
       popd
     '';
   };
