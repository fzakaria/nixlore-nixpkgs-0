From: "Bet4" <0xbet4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfstests: fix updateScript for git.kernel.org
Date: Tue, 07 Jul 2026 09:04:56 +0000
Message-ID: <539207.patch.07189450298c@nixpkgs.nixlore.dev>
In-Reply-To: <539207@nixpkgs.nixlore.dev>
References: <539207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539207/commits/07189450298cb4959e92c29dfaad45f0a285f2d2
X-GitHub-Login: bet4it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace nix-update-script with a custom updateScript that uses
git ls-remote --tags --refs to detect the latest version from
git.kernel.org, since nix-update cannot auto-detect versions from
this host (it only supports GitHub/GitLab/PyPI/npm etc.).

The custom script follows the same pattern used by the mailcap
package for its pagure.io hosting.
---
 pkgs/by-name/xf/xfstests/package.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfstests/package.nix b/pkgs/by-name/xf/xfstests/package.nix
index 4e44bce33c87..6e18aa424a10 100644
--- a/pkgs/by-name/xf/xfstests/package.nix
+++ b/pkgs/by-name/xf/xfstests/package.nix
@@ -29,8 +29,10 @@
   util-linux,
   which,
   writeScript,
+  writeShellScript,
   xfsprogs,
-  nix-update-script,
+  gitMinimal,
+  nix-update,
   runtimeShell,
 }:
 
@@ -157,7 +159,24 @@ stdenv.mkDerivation (finalAttrs: {
     }:$PATH
     exec ./check "$@"
   '';
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = writeShellScript "update-xfstests" ''
+    set -euo pipefail
+    export PATH=${
+      lib.makeBinPath [
+        coreutils
+        gitMinimal
+        gawk
+        nix-update
+      ]
+    }:$PATH
+    VERSION="$(git ls-remote --tags --refs https://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git \
+      | awk '{ print $2 }' \
+      | grep '^refs/tags/v' \
+      | sed 's|^refs/tags/v||' \
+      | sort -V \
+      | tail -n1)"
+    exec nix-update --version "$VERSION" xfstests "$@"
+  '';
 
   meta = {
     description = "Torture test suite for filesystems";
