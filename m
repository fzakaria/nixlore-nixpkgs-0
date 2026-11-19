From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librewolf-unwrapped: fix update script
Date: Thu, 19 Nov 2026 06:19:08 +0000
Message-ID: <590236.patch.f58670a6a140@nixpkgs.nixlore.dev>
In-Reply-To: <590236@nixpkgs.nixlore.dev>
References: <590236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590236/commits/f58670a6a14071e174987aa4270a77799f30c6de
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new sources removed the files containing the version information.
Now we get them from the Makefile

(cherry picked from commit 7562154ab2b794c20ad42f702bb4ce1057a10d87)
---
 pkgs/by-name/li/librewolf-unwrapped/update.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/update.nix b/pkgs/by-name/li/librewolf-unwrapped/update.nix
index d9d3e3d1cc44..ebb7337fbee5 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/update.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/update.nix
@@ -50,8 +50,8 @@ writeScript "update-librewolf" ''
   srcDir=$(jq -r .path < $prefetchOut)
   srcHash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(jq -r .sha256 < $prefetchOut))
 
-  ffVersion=$(<$srcDir/version)
-  lwRelease=$(<$srcDir/release)
+  ffVersion=$(grep VERSION $srcDir/Makefile | cut -d "=" -f 2 | sed 's/^[[:blank:]]*//' | head -n1)
+  lwRelease=$(grep RELEASE $srcDir/Makefile | cut -d "=" -f 2 | sed 's/^[[:blank:]]*//' | head -n1)
   lwVersion="$ffVersion-$lwRelease"
   echo "lwVersion=$lwVersion"
   echo "ffVersion=$ffVersion"
