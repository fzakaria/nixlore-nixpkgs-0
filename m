From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcc: remove sed logic, add pythonImportsCheck
Date: Thu, 24 Jul 2025 14:41:46 +0000
Message-ID: <428081.patch.b9ddb3a87986@nixpkgs.nixlore.dev>
In-Reply-To: <428081@nixpkgs.nixlore.dev>
References: <428081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428081/commits/b9ddb3a879868573d24e5ee26d74c020104267ce
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bc/bcc/package.nix b/pkgs/by-name/bc/bcc/package.nix
index 27cd51936203..608e81a4ddd3 100644
--- a/pkgs/by-name/bc/bcc/package.nix
+++ b/pkgs/by-name/bc/bcc/package.nix
@@ -104,12 +104,12 @@ python3Packages.buildPythonApplication rec {
         ln -s $f $bin
       fi
       substituteInPlace "$f" \
-        --replace '$(dirname $0)/lib' "$out/share/bcc/tools/lib"
+        --replace-quiet '$(dirname $0)/lib' "$out/share/bcc/tools/lib"
     done
-
-    sed -i -e "s!lib=.*!lib=$out/bin!" $out/bin/{java,ruby,node,python}gc
   '';
 
+  pythonImportsCheck = [ "bcc" ];
+
   postFixup = ''
     wrapPythonProgramsIn "$out/share/bcc/tools" "$out $pythonPath"
   '';
