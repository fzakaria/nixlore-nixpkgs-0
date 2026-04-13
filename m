From: "Jay Turner" <jaynicholasturner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gitkraken: simplify nodegit change
Date: Mon, 13 Apr 2026 11:44:15 +0000
Message-ID: <509534.patch.f7d3d0c85cc8@nixpkgs.nixlore.dev>
In-Reply-To: <509534@nixpkgs.nixlore.dev>
References: <509534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509534/commits/f7d3d0c85cc8b562f5b349adf2ff9ccfe22eb890
X-GitHub-Login: TurnrDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitkraken/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 5d8e3fef06f6..507c9eacde56 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -207,13 +207,9 @@ let
 
       # SSL and permissions fix for bundled nodegit
       pushd $out/share/${pname}/resources/app.asar.unpacked/node_modules/@axosoft/nodegit/build/Release
-      nodegitBinary=nodegit-ubuntu-20
-      if [ -e nodegit-x64-ubuntu-20.node ]; then
-        nodegitBinary=nodegit-x64-ubuntu-20
-      fi
-      mv $nodegitBinary.node $nodegitBinary-ssl-1.1.1.node
-      mv $nodegitBinary-ssl-static.node $nodegitBinary.node
-      chmod 755 $nodegitBinary.node
+      mv nodegit-x64-ubuntu-20.node nodegit-x64-ubuntu-20-ssl-1.1.1.node
+      mv nodegit-x64-ubuntu-20-ssl-static.node nodegit-x64-ubuntu-20.node
+      chmod 755 nodegit-ubuntu-20.node
       popd
 
       # Devendor bundled git
