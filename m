From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] makeScriptWriter: use structuredAttrs instead of passAsFile
Date: Wed, 11 Mar 2026 16:20:39 +0000
Message-ID: <498938.patch.455ed5340e29@nixpkgs.nixlore.dev>
In-Reply-To: <498938@nixpkgs.nixlore.dev>
References: <498938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498938/commits/455ed5340e29392be735d406a148e707cd2b2e8d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 43 ++++++++++++--------------
 1 file changed, 20 insertions(+), 23 deletions(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 5b6a2b2640fc..1e7121e022c5 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -110,25 +110,13 @@ rec {
       # at least two files: the executable and the wrapper.
       inner =
         pkgs.runCommandLocal name
-          (
-            {
-              inherit makeWrapperArgs;
-              nativeBuildInputs = [ makeBinaryWrapper ];
-              meta.mainProgram = name;
-            }
-            // (
-              if (types.str.check content) then
-                {
-                  inherit content interpreter;
-                  passAsFile = [ "content" ];
-                }
-              else
-                {
-                  inherit interpreter;
-                  contentPath = content;
-                }
-            )
-          )
+          {
+            inherit makeWrapperArgs content interpreter;
+            nativeBuildInputs = [ makeBinaryWrapper ];
+            __structuredAttrs = true;
+            meta.mainProgram = name;
+          }
+
           ''
             # On darwin a script cannot be used as an interpreter in a shebang but
             # there doesn't seem to be a limit to the size of shebang and multiple
@@ -154,8 +142,17 @@ rec {
             fi
 
             echo "#! $interpreterLine" > $out
-            cat "$contentPath" >> $out
+            ${
+              if types.str.check content then ''printf "%s" "$content" >> $out'' else ''cat "$content" >> $out''
+            }
             ${optionalString (check != "") ''
+              # Set in case $check refers to deprecated $contentPath
+              ${
+                if types.str.check content then
+                  ''contentPath="$TMPDIR/content"; printf "%s" "$content" > "$contentPath"''
+                else
+                  ''contentPath="$content"''
+              }
               ${check} $out
             ''}
             chmod +x $out
@@ -163,9 +160,9 @@ rec {
             # Relocate executable
             # Wrap it if makeWrapperArgs are specified
             mv $out tmp
-              mkdir -p $out/$(dirname "${path}")
-              mv tmp $out/${path}
-            if [ -n "''${makeWrapperArgs+''${makeWrapperArgs[@]}}" ]; then
+            mkdir -p $out/$(dirname "${path}")
+            mv tmp $out/${path}
+            if [[ -v makeWrapperArgs ]]; then
                 wrapProgram $out/${path} ''${makeWrapperArgs[@]}
             fi
           '';
