From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeBinWriter: use structuredAttrs instead of passAsFile, enable strictDeps
Date: Wed, 26 Aug 2026 00:34:44 +0000
Message-ID: <556579.patch.3d3cea1f044b@nixpkgs.nixlore.dev>
In-Reply-To: <556579@nixpkgs.nixlore.dev>
References: <556579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556579/commits/3d3cea1f044b172c51016a396fc1ccb15d4494ce
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 33 ++++++++++++--------------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 5b6a2b2640fc..21e115e55f71 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -257,23 +257,20 @@ rec {
       # This is required in order to support wrapping, as wrapped programs consist of at least two files: the executable and the wrapper.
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
-                  inherit content;
-                  passAsFile = [ "content" ];
-                }
-              else
-                { contentPath = content; }
-            )
-          )
+          {
+            inherit content makeWrapperArgs;
+            nativeBuildInputs = [ makeBinaryWrapper ];
+            strictDeps = true;
+            __structuredAttrs = true;
+            meta.mainProgram = name;
+          }
           ''
+            ${
+              if types.str.check content then
+                ''contentPath="$TMPDIR/content"; printf "%s" "$content" > "$contentPath"''
+              else
+                ''contentPath="$content"''
+            }
             ${compileScript}
             ${lib.optionalString strip "${lib.getBin buildPackages.bintools-unwrapped}/bin/${buildPackages.bintools-unwrapped.targetPrefix}strip -S $out"}
             # Sometimes binaries produced for darwin (e. g. by GHC) won't be valid
@@ -283,8 +280,8 @@ rec {
             mv $out tmp
             mkdir -p $out/$(dirname "${path}")
             mv tmp $out/${path}
-            if [ -n "''${makeWrapperArgs+''${makeWrapperArgs[@]}}" ]; then
-              wrapProgram $out/${path} ''${makeWrapperArgs[@]}
+            if [[ -v makeWrapperArgs ]]; then
+              wrapProgram $out/${path} "''${makeWrapperArgs[@]}"
             fi
           '';
     in
