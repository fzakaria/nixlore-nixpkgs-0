From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librewolf-unwrapped: fix update script
Date: Wed, 18 Nov 2026 21:33:34 +0000
Message-ID: <590083.patch.7562154ab2b7@nixpkgs.nixlore.dev>
In-Reply-To: <590083@nixpkgs.nixlore.dev>
References: <590083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590083/commits/7562154ab2b794c20ad42f702bb4ce1057a10d87
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new sources removed the files containing the version information.
Now we get them from the Makefile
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
