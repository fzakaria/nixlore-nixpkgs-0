From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] texlive: buildTeXEnv: format expression
Date: Tue, 12 Aug 2025 00:20:54 +0000
Message-ID: <432957.patch.6432891ca64a@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957/commits/6432891ca64a720bf227283f3d1dbefb98488448
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typesetting/tex/texlive/build-tex-env.nix | 127 +++++++++---------
 1 file changed, 64 insertions(+), 63 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
index 6318a5b57733..7d00099ece85 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
@@ -410,78 +410,79 @@ lib.fix (
     updmapLines = { pname, fontMaps, ... }: [ "# from ${pname}:" ] ++ fontMaps;
 
   in
-      # no indent for git diff purpose
-      buildEnv {
-
-        inherit name;
-
-        # remove fake derivations (without 'outPath') to avoid undesired build dependencies
-        paths =
-          builtins.catAttrs "outPath" pkgList.bin
-          ++ lib.optionals (!__combine && __formatsOf == null) pkgList.formats
-          ++ lib.optional __combine doc;
-        pathsToLink = [
-          "/"
-          "/share/texmf-var/scripts"
-          "/share/texmf-var/tex/generic/config"
-          "/share/texmf-var/web2c"
-          "/share/texmf-config"
-          "/bin" # ensure these are writeable directories
-        ];
-
-        postBuild = ''
-          . "${./build-tex-env.sh}"
-        '';
-
-        derivationArgs = {
-          # use attrNames, attrValues to ensure the two lists are sorted in the same way
-          outputs = [
-            "out"
-          ]
-          ++ lib.optionals (!__combine && __formatsOf == null) (builtins.attrNames nonEnvOutputs);
-          otherOutputs = lib.optionals (!__combine && __formatsOf == null) (
-            builtins.attrValues nonEnvOutputs
-          );
+  buildEnv {
+
+    inherit name;
+
+    # remove fake derivations (without 'outPath') to avoid undesired build dependencies
+    paths =
+      builtins.catAttrs "outPath" pkgList.bin
+      ++ lib.optionals (!__combine && __formatsOf == null) pkgList.formats
+      ++ lib.optional __combine doc;
+    pathsToLink = [
+      "/"
+      "/share/texmf-var/scripts"
+      "/share/texmf-var/tex/generic/config"
+      "/share/texmf-var/web2c"
+      "/share/texmf-config"
+      "/bin" # ensure these are writeable directories
+    ];
+
+    postBuild = ''
+      . "${./build-tex-env.sh}"
+    '';
+
+    derivationArgs = {
+      # use attrNames, attrValues to ensure the two lists are sorted in the same way
+      outputs = [
+        "out"
+      ]
+      ++ lib.optionals (!__combine && __formatsOf == null) (builtins.attrNames nonEnvOutputs);
+      otherOutputs = lib.optionals (!__combine && __formatsOf == null) (
+        builtins.attrValues nonEnvOutputs
+      );
 
-          nativeBuildInputs = [
-            makeWrapper
-            libfaketime
-            tl."texlive.infra" # mktexlsr
-            tl.texlive-scripts # fmtutil, updmap
-            tl.texlive-scripts-extra # texlinks
-            perl
-          ];
+      nativeBuildInputs = [
+        makeWrapper
+        libfaketime
+        tl."texlive.infra" # mktexlsr
+        tl.texlive-scripts # fmtutil, updmap
+        tl.texlive-scripts-extra # texlinks
+        perl
+      ];
 
-          buildInputs = [
-            coreutils
-            gawk
-            gnugrep
-            gnused
-          ]
-          ++ lib.optional needsGhostscript ghostscript;
+      buildInputs = [
+        coreutils
+        gawk
+        gnugrep
+        gnused
+      ]
+      ++ lib.optional needsGhostscript ghostscript;
 
-          inherit passthru __combine;
-          __formatsOf = __formatsOf.pname or null;
+      inherit passthru __combine;
+      __formatsOf = __formatsOf.pname or null;
 
-          inherit texmfdist texmfroot;
+      inherit texmfdist texmfroot;
 
-          fontconfigFile = makeFontsConf { fontDirectories = [ "${texmfroot}/texmf-dist/fonts" ]; };
+      fontconfigFile = makeFontsConf { fontDirectories = [ "${texmfroot}/texmf-dist/fonts" ]; };
 
-          fmtutilCnf = assembleConfigLines fmtutilLines pkgList.sortedFormatPkgs;
-          updmapCfg = assembleConfigLines updmapLines pkgList.sortedFontMaps;
+      fmtutilCnf = assembleConfigLines fmtutilLines pkgList.sortedFormatPkgs;
+      updmapCfg = assembleConfigLines updmapLines pkgList.sortedFontMaps;
 
-          languageDat = assembleConfigLines langDatLines pkgList.sortedHyphenPatterns;
-          languageDef = assembleConfigLines langDefLines pkgList.sortedHyphenPatterns;
-          languageLua = assembleConfigLines langLuaLines pkgList.sortedHyphenPatterns;
+      languageDat = assembleConfigLines langDatLines pkgList.sortedHyphenPatterns;
+      languageDef = assembleConfigLines langDefLines pkgList.sortedHyphenPatterns;
+      languageLua = assembleConfigLines langLuaLines pkgList.sortedHyphenPatterns;
 
-          postactionScripts = builtins.catAttrs "postactionScript" pkgList.tlpkg;
+      postactionScripts = builtins.catAttrs "postactionScript" pkgList.tlpkg;
 
-          allowSubstitutes = true;
-          preferLocalBuild = false;
+      allowSubstitutes = true;
+      preferLocalBuild = false;
 
-          meta = meta // lib.optionalAttrs (!__combine && __formatsOf == null) {
-            inherit (pkgList) outputsToInstall;
-          };
+      meta =
+        meta
+        // lib.optionalAttrs (!__combine && __formatsOf == null) {
+          inherit (pkgList) outputsToInstall;
         };
-      }
+    };
+  }
 )
