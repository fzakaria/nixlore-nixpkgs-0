From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] texlive: buildTeXEnv: use buildEnv with derivationArgs instead of custom buildEnv'
Date: Tue, 12 Aug 2025 00:20:53 +0000
Message-ID: <432957.patch.d206494ed2f2@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957/commits/d206494ed2f227da3328a80fdc36f7d2360cfe40
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typesetting/tex/texlive/build-tex-env.nix | 142 ++++++++----------
 1 file changed, 61 insertions(+), 81 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
index 021bcd119e91..6318a5b57733 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
@@ -44,28 +44,6 @@ lib.fix (
   }@args:
 
   let
-    ### buildEnv with custom attributes
-    buildEnv' =
-      args:
-      (buildEnv (
-        {
-          inherit pname version;
-
-          inherit (args) paths;
-        }
-        // lib.optionalAttrs (args ? extraOutputsToInstall) { inherit (args) extraOutputsToInstall; }
-        // lib.optionalAttrs (args ? pathsToLink) { inherit (args) pathsToLink; }
-      )).overrideAttrs
-        (
-          removeAttrs args [
-            "extraOutputsToInstall"
-            "pathsToLink"
-            "name"
-            "paths"
-            "pkgs"
-          ]
-        );
-
     ### texlive.combine backward compatibility
     # if necessary, convert old style { pkgs = [ ... ]; } packages to attribute sets
     isOldPkgList = p: !p.outputSpecified or false && p ? pkgs && builtins.all (p: p ? tlType) p.pkgs;
@@ -230,7 +208,7 @@ lib.fix (
 
     name = "${pname}-${version}";
 
-    texmfdist = buildEnv' {
+    texmfdist = buildEnv {
       name = "${name}-texmfdist";
 
       # remove fake derivations (without 'outPath') to avoid undesired build dependencies
@@ -299,19 +277,21 @@ lib.fix (
     # other outputs
     nonEnvOutputs = lib.genAttrs pkgList.nonEnvOutputs (
       outName:
-      buildEnv' {
+      buildEnv {
         inherit name;
-        outputs = [ outName ];
         paths = builtins.catAttrs "outPath" (
           pkgList.otherOutputs.${outName} or [ ] ++ pkgList.specifiedOutputs.${outName} or [ ]
         );
-        # force the output to be ${outName} or nix-env will not work
-        nativeBuildInputs = [
-          (writeShellScript "force-output.sh" ''
-            export out="''${${outName}-}"
-          '')
-        ];
-        inherit meta passthru;
+        derivationArgs = {
+          outputs = [ outName ];
+          nativeBuildInputs = [
+            # force the output to be ${outName} or nix-env will not work
+            (writeShellScript "force-output.sh" ''
+              export out="''${${outName}-}"
+            '')
+          ];
+          inherit meta passthru;
+        };
       }
     );
 
@@ -429,21 +409,12 @@ lib.fix (
 
     updmapLines = { pname, fontMaps, ... }: [ "# from ${pname}:" ] ++ fontMaps;
 
-    out =
-      # no indent for git diff purposes
-      buildEnv' {
+  in
+      # no indent for git diff purpose
+      buildEnv {
 
         inherit name;
 
-        # use attrNames, attrValues to ensure the two lists are sorted in the same way
-        outputs = [
-          "out"
-        ]
-        ++ lib.optionals (!__combine && __formatsOf == null) (builtins.attrNames nonEnvOutputs);
-        otherOutputs = lib.optionals (!__combine && __formatsOf == null) (
-          builtins.attrValues nonEnvOutputs
-        );
-
         # remove fake derivations (without 'outPath') to avoid undesired build dependencies
         paths =
           builtins.catAttrs "outPath" pkgList.bin
@@ -458,50 +429,59 @@ lib.fix (
           "/bin" # ensure these are writeable directories
         ];
 
-        nativeBuildInputs = [
-          makeWrapper
-          libfaketime
-          tl."texlive.infra" # mktexlsr
-          tl.texlive-scripts # fmtutil, updmap
-          tl.texlive-scripts-extra # texlinks
-          perl
-        ];
+        postBuild = ''
+          . "${./build-tex-env.sh}"
+        '';
 
-        buildInputs = [
-          coreutils
-          gawk
-          gnugrep
-          gnused
-        ]
-        ++ lib.optional needsGhostscript ghostscript;
+        derivationArgs = {
+          # use attrNames, attrValues to ensure the two lists are sorted in the same way
+          outputs = [
+            "out"
+          ]
+          ++ lib.optionals (!__combine && __formatsOf == null) (builtins.attrNames nonEnvOutputs);
+          otherOutputs = lib.optionals (!__combine && __formatsOf == null) (
+            builtins.attrValues nonEnvOutputs
+          );
 
-        inherit meta passthru __combine;
-        __formatsOf = __formatsOf.pname or null;
+          nativeBuildInputs = [
+            makeWrapper
+            libfaketime
+            tl."texlive.infra" # mktexlsr
+            tl.texlive-scripts # fmtutil, updmap
+            tl.texlive-scripts-extra # texlinks
+            perl
+          ];
+
+          buildInputs = [
+            coreutils
+            gawk
+            gnugrep
+            gnused
+          ]
+          ++ lib.optional needsGhostscript ghostscript;
 
-        inherit texmfdist texmfroot;
+          inherit passthru __combine;
+          __formatsOf = __formatsOf.pname or null;
 
-        fontconfigFile = makeFontsConf { fontDirectories = [ "${texmfroot}/texmf-dist/fonts" ]; };
+          inherit texmfdist texmfroot;
 
-        fmtutilCnf = assembleConfigLines fmtutilLines pkgList.sortedFormatPkgs;
-        updmapCfg = assembleConfigLines updmapLines pkgList.sortedFontMaps;
+          fontconfigFile = makeFontsConf { fontDirectories = [ "${texmfroot}/texmf-dist/fonts" ]; };
 
-        languageDat = assembleConfigLines langDatLines pkgList.sortedHyphenPatterns;
-        languageDef = assembleConfigLines langDefLines pkgList.sortedHyphenPatterns;
-        languageLua = assembleConfigLines langLuaLines pkgList.sortedHyphenPatterns;
+          fmtutilCnf = assembleConfigLines fmtutilLines pkgList.sortedFormatPkgs;
+          updmapCfg = assembleConfigLines updmapLines pkgList.sortedFontMaps;
 
-        postactionScripts = builtins.catAttrs "postactionScript" pkgList.tlpkg;
+          languageDat = assembleConfigLines langDatLines pkgList.sortedHyphenPatterns;
+          languageDef = assembleConfigLines langDefLines pkgList.sortedHyphenPatterns;
+          languageLua = assembleConfigLines langLuaLines pkgList.sortedHyphenPatterns;
 
-        postBuild = ''
-          . "${./build-tex-env.sh}"
-        '';
+          postactionScripts = builtins.catAttrs "postactionScript" pkgList.tlpkg;
 
-        allowSubstitutes = true;
-        preferLocalBuild = false;
-      };
-  in
-  # outputsToInstall must be set *after* overrideAttrs (used in buildEnv') or it fails the checkMeta tests
-  if __combine || __formatsOf != null then
-    out
-  else
-    lib.addMetaAttrs { inherit (pkgList) outputsToInstall; } out
+          allowSubstitutes = true;
+          preferLocalBuild = false;
+
+          meta = meta // lib.optionalAttrs (!__combine && __formatsOf == null) {
+            inherit (pkgList) outputsToInstall;
+          };
+        };
+      }
 )
