From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.clustershell: filter out dicts when using `substituteInPlace`
Date: Sat, 14 Nov 2026 07:05:15 +0000
Message-ID: <587992.patch.2196dbb11392@nixpkgs.nixlore.dev>
In-Reply-To: <587992@nixpkgs.nixlore.dev>
References: <587992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587992/commits/2196dbb113924a1e60a5f2fed4fae92285d0825a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clustershell/default.nix    | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/clustershell/default.nix b/pkgs/development/python-modules/clustershell/default.nix
index 2c63cf3d08a7..e421c782985a 100644
--- a/pkgs/development/python-modules/clustershell/default.nix
+++ b/pkgs/development/python-modules/clustershell/default.nix
@@ -40,14 +40,16 @@ buildPythonPackage (finalAttrs: {
       --replace-fail '"/bin/sh"' '"${bash}/bin/sh"'
 
     for f in tests/*; do
-      substituteInPlace $f \
-        --replace-quiet '/bin/hostname'   '${hostname}/bin/hostname' \
-        --replace-quiet '/bin/sleep'      'sleep' \
-        --replace-quiet '/bin/echo'       'echo' \
-        --replace-quiet '/bin/uname'      'uname' \
-        --replace-quiet '/bin/false'      'false' \
-        --replace-quiet '/bin/true'       'true' \
-        --replace-quiet '/usr/bin/printf' 'printf'
+      if [ -f $f ]; then
+        substituteInPlace $f \
+          --replace-quiet '/bin/hostname'   '${hostname}/bin/hostname' \
+          --replace-quiet '/bin/sleep'      'sleep' \
+          --replace-quiet '/bin/echo'       'echo' \
+          --replace-quiet '/bin/uname'      'uname' \
+          --replace-quiet '/bin/false'      'false' \
+          --replace-quiet '/bin/true'       'true' \
+          --replace-quiet '/usr/bin/printf' 'printf'
+      fi
     done
   '';
 
