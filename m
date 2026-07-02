From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mkCoqDerivation: make a wrapper on top of mkRocqDerivation
Date: Thu, 02 Jul 2026 15:53:04 +0000
Message-ID: <537856.patch.0235b9517ea7@nixpkgs.nixlore.dev>
In-Reply-To: <537856@nixpkgs.nixlore.dev>
References: <537856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537856/commits/0235b9517ea76be81eb471bd5cdb1718a6300547
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/coq/default.nix             |   2 +-
 .../science/logic/rocq-core/default.nix       |   2 +-
 pkgs/build-support/coq/default.nix            | 246 ------------------
 pkgs/build-support/coq/meta-fetch/default.nix | 215 ---------------
 pkgs/build-support/rocq/default.nix           |  16 +-
 .../build-support/rocq/meta-fetch/default.nix | 215 +++++++++++++++
 .../coq-modules/coq-elpi/default.nix          |   6 +-
 .../coq-modules/stalmarck/default.nix         |   6 +-
 .../vscoq-language-server/default.nix         |   2 +-
 pkgs/top-level/coq-packages.nix               |  19 +-
 pkgs/top-level/rocq-packages.nix              |   2 +-
 11 files changed, 253 insertions(+), 478 deletions(-)
 delete mode 100644 pkgs/build-support/coq/default.nix
 delete mode 100644 pkgs/build-support/coq/meta-fetch/default.nix
 create mode 100644 pkgs/build-support/rocq/meta-fetch/default.nix

diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
index cee47f70a062..aedee50cefef 100644
--- a/pkgs/applications/science/logic/coq/default.nix
+++ b/pkgs/applications/science/logic/coq/default.nix
@@ -79,7 +79,7 @@ let
   };
   releaseRev = v: "V${v}";
   fetched =
-    import ../../../../build-support/coq/meta-fetch/default.nix
+    import ../../../../build-support/rocq/meta-fetch/default.nix
       {
         inherit
           lib
diff --git a/pkgs/applications/science/logic/rocq-core/default.nix b/pkgs/applications/science/logic/rocq-core/default.nix
index 6f1c384d005f..a6501daaaa3f 100644
--- a/pkgs/applications/science/logic/rocq-core/default.nix
+++ b/pkgs/applications/science/logic/rocq-core/default.nix
@@ -32,7 +32,7 @@ let
   };
   releaseRev = v: "V${v}";
   fetched =
-    import ../../../../build-support/coq/meta-fetch/default.nix
+    import ../../../../build-support/rocq/meta-fetch/default.nix
       {
         inherit
           lib
diff --git a/pkgs/build-support/coq/default.nix b/pkgs/build-support/coq/default.nix
deleted file mode 100644
index 3c9670f4f65e..000000000000
--- a/pkgs/build-support/coq/default.nix
+++ /dev/null
@@ -1,246 +0,0 @@
-{
-  lib,
-  stdenv,
-  coqPackages,
-  coq,
-  which,
-  fetchzip,
-  fetchurl,
-  dune,
-}@args:
-
-let
-  lib = import ./extra-lib.nix {
-    inherit (args) lib;
-  };
-
-  inherit (lib)
-    concatStringsSep
-    flip
-    foldl
-    isFunction
-    isString
-    optional
-    optionalAttrs
-    optionals
-    optionalString
-    pred
-    remove
-    switch
-    versions
-    ;
-
-  inherit (lib.attrsets) removeAttrs;
-  inherit (lib.strings) match;
-
-  isGitHubDomain = d: match "^github.*" d != null;
-  isGitLabDomain = d: match "^gitlab.*" d != null;
-in
-
-{
-  pname,
-  version ? null,
-  fetcher ? null,
-  owner ? "rocq-community",
-  domain ? "github.com",
-  repo ? pname,
-  defaultVersion ? null,
-  releaseRev ? (v: v),
-  displayVersion ? { },
-  release ? { },
-  buildInputs ? [ ],
-  nativeBuildInputs ? [ ],
-  extraBuildInputs ? [ ],
-  extraNativeBuildInputs ? [ ],
-  overrideBuildInputs ? [ ],
-  overrideNativeBuildInputs ? [ ],
-  namePrefix ? [ "coq" ],
-  enableParallelBuilding ? true,
-  extraInstallFlags ? [ ],
-  setCOQBIN ? true,
-  mlPlugin ? false,
-  useMelquiondRemake ? null,
-  dropAttrs ? [ ],
-  keepAttrs ? [ ],
-  dropDerivationAttrs ? [ ],
-  useDuneifVersion ? (x: false),
-  useDune ? false,
-  opam-name ? (concatStringsSep "-" (namePrefix ++ [ pname ])),
-  ...
-}@args:
-let
-  args-to-remove = foldl (flip remove) (
-    [
-      "version"
-      "fetcher"
-      "repo"
-      "owner"
-      "domain"
-      "releaseRev"
-      "displayVersion"
-      "defaultVersion"
-      "useMelquiondRemake"
-      "release"
-      "buildInputs"
-      "nativeBuildInputs"
-      "extraBuildInputs"
-      "extraNativeBuildInputs"
-      "overrideBuildInputs"
-      "overrideNativeBuildInputs"
-      "namePrefix"
-      "meta"
-      "useDuneifVersion"
-      "useDune"
-      "opam-name"
-      "extraInstallFlags"
-      "setCOQBIN"
-      "mlPlugin"
-      "dropAttrs"
-      "dropDerivationAttrs"
-      "keepAttrs"
-      "env"
-    ]
-    ++ dropAttrs
-  ) keepAttrs;
-  fetch =
-    import ../coq/meta-fetch/default.nix
-      {
-        inherit
-          lib
-          stdenv
-          fetchzip
-          fetchurl
-          ;
-      }
-      (
-        {
-          inherit release releaseRev;
-          location = { inherit domain owner repo; };
-        }
-        // optionalAttrs (args ? fetcher) { inherit fetcher; }
-      );
-  fetched = fetch (if version != null then version else defaultVersion);
-  display-pkg =
-    n: sep: v:
-    let
-      d = displayVersion.${n} or (if sep == "" then ".." else true);
-    in
-    n
-    + optionalString (v != "" && v != null) (
-      switch d [
-        {
-          case = true;
-          out = sep + v;
-        }
-        {
-          case = ".";
-          out = sep + versions.major v;
-        }
-        {
-          case = "..";
-          out = sep + versions.majorMinor v;
-        }
-        {
-          case = "...";
-          out = sep + versions.majorMinorPatch v;
-        }
-        {
-          case = isFunction;
-          out = optionalString (d v != "") (sep + d v);
-        }
-        {
-          case = isString;
-          out = optionalString (d != "") (sep + d);
-        }
-      ] ""
-    )
-    + optionalString (v == null) "-broken";
-  append-version = p: n: p + display-pkg n "" coqPackages.${n}.version + "-";
-  prefix-name = foldl append-version "" namePrefix;
-  useDune = args.useDune or (useDuneifVersion fetched.version);
-  coqlib-flags = [
-    "COQLIBINSTALL=$(out)/lib/coq/${coq.coq-version}/user-contrib"
-    "COQPLUGININSTALL=$(OCAMLFIND_DESTDIR)"
-  ];
-  docdir-flags = [ "COQDOCINSTALL=$(out)/share/coq/${coq.coq-version}/user-contrib" ];
-  COQUSERCONTRIB = "$out/lib/coq/${coq.coq-version}/user-contrib";
-in
-stdenv.mkDerivation (
-  removeAttrs (
-    {
-
-      name = prefix-name + (display-pkg pname "-" fetched.version);
-
-      inherit (fetched) version src;
-
-      nativeBuildInputs =
-        args.overrideNativeBuildInputs or (
-          [ which ]
-          ++ optional useDune dune
-          ++ optionals (useDune || mlPlugin) [
-            coq.ocamlPackages.ocaml
-            coq.ocamlPackages.findlib
-          ]
-          ++ (args.nativeBuildInputs or [ ])
-          ++ extraNativeBuildInputs
-        );
-      buildInputs =
-        args.overrideBuildInputs or ([ coq ] ++ (args.buildInputs or [ ]) ++ extraBuildInputs);
-      inherit enableParallelBuilding;
-
-      env =
-        optionalAttrs setCOQBIN {
-          COQBIN = "${coq}/bin/";
-        }
-        // optionalAttrs (args ? useMelquiondRemake) {
-          inherit COQUSERCONTRIB;
-        }
-        // (args.env or { });
-
-      meta =
-        (
-          {
-            platforms = coq.meta.platforms;
-          }
-          // (switch domain [
-            {
-              case = pred.union isGitHubDomain isGitLabDomain;
-              out = {
-                homepage = "https://${domain}/${owner}/${repo}";
-              };
-            }
-          ] { })
-          // optionalAttrs (fetched.broken or false) {
-            coqFilter = true;
-            broken = true;
-          }
-        )
-        // (args.meta or { });
-
-    }
-    // (optionalAttrs (!args ? installPhase && !args ? useMelquiondRemake) {
-      installFlags = coqlib-flags ++ docdir-flags ++ extraInstallFlags;
-    })
-    // (optionalAttrs useDune {
-      buildPhase = ''
-        runHook preBuild
-        dune build -p ${opam-name} ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
-        runHook postBuild
-      '';
-      installPhase = ''
-        runHook preInstall
-        dune install --prefix=$out --libdir $OCAMLFIND_DESTDIR ${opam-name}
-        mkdir $out/lib/coq/
-        mv $OCAMLFIND_DESTDIR/coq $out/lib/coq/${coq.coq-version}
-        runHook postInstall
-      '';
-    })
-    // (optionalAttrs (args ? useMelquiondRemake) {
-      preConfigurePhases = [ "autoconf" ];
-      configureFlags = [ "--libdir=${COQUSERCONTRIB}/${useMelquiondRemake.logpath or ""}" ];
-      buildPhase = "./remake -j$NIX_BUILD_CORES";
-      installPhase = "./remake install";
-    })
-    // (removeAttrs args args-to-remove)
-  ) dropDerivationAttrs
-)
diff --git a/pkgs/build-support/coq/meta-fetch/default.nix b/pkgs/build-support/coq/meta-fetch/default.nix
deleted file mode 100644
index 9a992ebabe01..000000000000
--- a/pkgs/build-support/coq/meta-fetch/default.nix
+++ /dev/null
@@ -1,215 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchzip,
-}@args:
-
-let
-  lib = import ../extra-lib.nix {
-    inherit (args) lib;
-  };
-
-  inherit (lib)
-    attrNames
-    fakeHash
-    filter
-    findFirst
-    head
-    isAttrs
-    isPath
-    isString
-    last
-    length
-    optionalAttrs
-    pathExists
-    pred
-    sort
-    switch
-    switch-if
-    versionOlder
-    versions
-    warn
-    ;
-
-  inherit (lib.strings) match split;
-
-  default-fetcher =
-    {
-      domain ? "github.com",
-      owner ? "",
-      repo,
-      rev,
-      name ? "source",
-      hash ? null,
-      sha256 ? null,
-      artifact ? null,
-      ...
-    }@args:
-    let
-      kind =
-        switch-if
-          [
-            {
-              cond = artifact != null;
-              out = {
-                ext = "tbz";
-                fmt = "tbz";
-                fetchfun = fetchurl;
-              };
-            }
-            {
-              cond = args ? hash || args ? sha256;
-              out = {
-                ext = "zip";
-                fmt = "zip";
-                fetchfun = fetchzip;
-              };
-            }
-          ]
-          {
-            ext = "tar.gz";
-            fmt = "tarball";
-            fetchfun = fetchTarball;
-          };
-    in
-    with kind;
-    let
-      pr = match "^#(.*)$" rev;
-      url = switch-if [
-        {
-          cond = pr == null && (match "^github.*" domain) != null && artifact != null;
-          out = "https://github.com/${owner}/${repo}/releases/download/${rev}/${artifact}";
-        }
-        {
-          cond = pr == null && (match "^github.*" domain) != null;
-          out = "https://${domain}/${owner}/${repo}/archive/${rev}.${ext}";
-        }
-        {
-          cond = pr != null && (match "^github.*" domain) != null;
-          out = "https://api.${domain}/repos/${owner}/${repo}/${fmt}/pull/${head pr}/head";
-        }
-        {
-          cond = pr == null && (match "^gitlab.*" domain) != null;
-          out = "https://${domain}/${owner}/${repo}/-/archive/${rev}/${repo}-${rev}.${ext}";
-        }
-        {
-          cond = (match "(www.)?mpi-sws.org" domain) != null;
-          out = "https://www.mpi-sws.org/~${owner}/${repo}/download/${repo}-${rev}.${ext}";
-        }
-      ] (throw "meta-fetch: no fetcher found for domain ${domain} on ${rev}");
-      fetch =
-        x:
-        fetchfun (
-          if args ? hash then
-            (x // { inherit hash; })
-          else if args ? sha256 then
-            (x // { inherit sha256; })
-          else
-            x
-        );
-    in
-    fetch { inherit url; };
-in
-{
-  fetcher ? default-fetcher,
-  location,
-  release ? { },
-  releaseRev ? (v: v),
-  releaseArtifact ? (v: null),
-}:
-let
-  isVersion = x: isString x && match "^/.*" x == null && release ? ${x};
-  shortVersion =
-    x:
-    if (isString x && match "^/.*" x == null) then
-      findFirst (v: versions.majorMinor v == x) null (sort (l: r: versionOlder r l) (attrNames release))
-    else
-      null;
-  isShortVersion = x: shortVersion x != null;
-  isPathString = x: isString x && match "^/.*" x != null && pathExists x;
-in
-arg:
-switch arg [
-  {
-    case = isNull;
-    out = {
-      version = "broken";
-      src = "";
-      broken = true;
-    };
-  }
-  {
-    case = isPathString;
-    out = {
-      version = "dev";
-      src = arg;
-    };
-  }
-  {
-    case = pred.union isVersion isShortVersion;
-    out =
-      let
-        v = if isVersion arg then arg else shortVersion arg;
-        r = release.${v};
-        rv =
-          r
-          // (
-            if r ? "hash" then
-              if r ? "sha256" then
-                throw "only one of `hash` (preferred) or `sha256` can be set"
-              else
-                { hash = if r.hash == "" then fakeHash else r.hash; }
-            else if r.sha256 or "" != "" then
-              { inherit (r) sha256; }
-            else
-              warn "Release `hash` not explicitly set, defaulting to `lib.fakeHash`" { hash = fakeHash; }
-          );
-      in
-      {
-        version = rv.version or v;
-        src =
-          rv.src or (fetcher (
-            location
-            // {
-              rev = releaseRev v;
-              artifact = releaseArtifact v;
-            }
-            // rv
-          ));
-      };
-  }
-  {
-    case = isString;
-    out =
-      let
-        splitted = filter isString (split ":" arg);
-        rev = last splitted;
-        has-owner = length splitted > 1;
-        version = "dev";
-      in
-      {
-        inherit version;
-        src = fetcher (
-          location // { inherit rev; } // (optionalAttrs has-owner { owner = head splitted; })
-        );
-      };
-  }
-  {
-    case = isAttrs;
-    out = {
-      version = arg.version or "dev";
-      src = (arg.fetcher or fetcher) (location // (arg.location or { }));
-    };
-  }
-  {
-    case = isPath;
-    out = {
-      version = "dev";
-      src = builtins.path {
-        path = arg;
-        name = location.name or "source";
-      };
-    };
-  }
-] (throw "not a valid source description")
diff --git a/pkgs/build-support/rocq/default.nix b/pkgs/build-support/rocq/default.nix
index 7a7c5fba7b25..68181efcfb44 100644
--- a/pkgs/build-support/rocq/default.nix
+++ b/pkgs/build-support/rocq/default.nix
@@ -3,15 +3,16 @@
   stdenv,
   rocqPackages,
   rocq-core,
+  coq,
   which,
   fetchzip,
   fetchurl,
   dune,
-}@args:
+}@args0:
 
 let
   lib = import ./extra-lib.nix {
-    inherit (args) lib;
+    inherit (args0) lib;
   };
 
   inherit (lib)
@@ -66,6 +67,8 @@ in
   useDuneifVersion ? (x: false),
   useDune ? false,
   opam-name ? (concatStringsSep "-" (namePrefix ++ [ pname ])),
+  useCoq ? false,
+  useCoqifVersion ? (x: false),
   ...
 }@args:
 let
@@ -99,11 +102,13 @@ let
       "dropDerivationAttrs"
       "keepAttrs"
       "env"
+      "useCoq"
+      "useCoqifVersion"
     ]
     ++ dropAttrs
   ) keepAttrs;
   fetch =
-    import ../coq/meta-fetch/default.nix
+    import ../rocq/meta-fetch/default.nix
       {
         inherit
           lib
@@ -158,6 +163,8 @@ let
   append-version = p: n: p + display-pkg n "" rocqPackages.${n}.version + "-";
   prefix-name = foldl append-version "" namePrefix;
   useDune = args.useDune or (useDuneifVersion fetched.version);
+  useCoq = args.useCoq or (useCoqifVersion fetched.version);
+  rocq-core = if useCoq then coq // { rocq-version = coq.coq-version; } else args0.rocq-core;
   rocqlib-flags = [
     "COQLIBINSTALL=$(out)/lib/coq/${rocq-core.rocq-version}/user-contrib"
     "COQPLUGININSTALL=$(OCAMLFIND_DESTDIR)"
@@ -190,9 +197,10 @@ stdenv.mkDerivation (
       inherit enableParallelBuilding;
 
       env =
-        optionalAttrs setROCQBIN {
+        optionalAttrs (setROCQBIN && !useCoq) {
           ROCQBIN = "${rocq-core}/bin/";
         }
+        // optionalAttrs (setROCQBIN && useCoq) { COQBIN = "${rocq-core}/bin/"; }
         // optionalAttrs (args ? useMelquiondRemake) {
           inherit COQUSERCONTRIB;
         }
diff --git a/pkgs/build-support/rocq/meta-fetch/default.nix b/pkgs/build-support/rocq/meta-fetch/default.nix
new file mode 100644
index 000000000000..9a992ebabe01
--- /dev/null
+++ b/pkgs/build-support/rocq/meta-fetch/default.nix
@@ -0,0 +1,215 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchzip,
+}@args:
+
+let
+  lib = import ../extra-lib.nix {
+    inherit (args) lib;
+  };
+
+  inherit (lib)
+    attrNames
+    fakeHash
+    filter
+    findFirst
+    head
+    isAttrs
+    isPath
+    isString
+    last
+    length
+    optionalAttrs
+    pathExists
+    pred
+    sort
+    switch
+    switch-if
+    versionOlder
+    versions
+    warn
+    ;
+
+  inherit (lib.strings) match split;
+
+  default-fetcher =
+    {
+      domain ? "github.com",
+      owner ? "",
+      repo,
+      rev,
+      name ? "source",
+      hash ? null,
+      sha256 ? null,
+      artifact ? null,
+      ...
+    }@args:
+    let
+      kind =
+        switch-if
+          [
+            {
+              cond = artifact != null;
+              out = {
+                ext = "tbz";
+                fmt = "tbz";
+                fetchfun = fetchurl;
+              };
+            }
+            {
+              cond = args ? hash || args ? sha256;
+              out = {
+                ext = "zip";
+                fmt = "zip";
+                fetchfun = fetchzip;
+              };
+            }
+          ]
+          {
+            ext = "tar.gz";
+            fmt = "tarball";
+            fetchfun = fetchTarball;
+          };
+    in
+    with kind;
+    let
+      pr = match "^#(.*)$" rev;
+      url = switch-if [
+        {
+          cond = pr == null && (match "^github.*" domain) != null && artifact != null;
+          out = "https://github.com/${owner}/${repo}/releases/download/${rev}/${artifact}";
+        }
+        {
+          cond = pr == null && (match "^github.*" domain) != null;
+          out = "https://${domain}/${owner}/${repo}/archive/${rev}.${ext}";
+        }
+        {
+          cond = pr != null && (match "^github.*" domain) != null;
+          out = "https://api.${domain}/repos/${owner}/${repo}/${fmt}/pull/${head pr}/head";
+        }
+        {
+          cond = pr == null && (match "^gitlab.*" domain) != null;
+          out = "https://${domain}/${owner}/${repo}/-/archive/${rev}/${repo}-${rev}.${ext}";
+        }
+        {
+          cond = (match "(www.)?mpi-sws.org" domain) != null;
+          out = "https://www.mpi-sws.org/~${owner}/${repo}/download/${repo}-${rev}.${ext}";
+        }
+      ] (throw "meta-fetch: no fetcher found for domain ${domain} on ${rev}");
+      fetch =
+        x:
+        fetchfun (
+          if args ? hash then
+            (x // { inherit hash; })
+          else if args ? sha256 then
+            (x // { inherit sha256; })
+          else
+            x
+        );
+    in
+    fetch { inherit url; };
+in
+{
+  fetcher ? default-fetcher,
+  location,
+  release ? { },
+  releaseRev ? (v: v),
+  releaseArtifact ? (v: null),
+}:
+let
+  isVersion = x: isString x && match "^/.*" x == null && release ? ${x};
+  shortVersion =
+    x:
+    if (isString x && match "^/.*" x == null) then
+      findFirst (v: versions.majorMinor v == x) null (sort (l: r: versionOlder r l) (attrNames release))
+    else
+      null;
+  isShortVersion = x: shortVersion x != null;
+  isPathString = x: isString x && match "^/.*" x != null && pathExists x;
+in
+arg:
+switch arg [
+  {
+    case = isNull;
+    out = {
+      version = "broken";
+      src = "";
+      broken = true;
+    };
+  }
+  {
+    case = isPathString;
+    out = {
+      version = "dev";
+      src = arg;
+    };
+  }
+  {
+    case = pred.union isVersion isShortVersion;
+    out =
+      let
+        v = if isVersion arg then arg else shortVersion arg;
+        r = release.${v};
+        rv =
+          r
+          // (
+            if r ? "hash" then
+              if r ? "sha256" then
+                throw "only one of `hash` (preferred) or `sha256` can be set"
+              else
+                { hash = if r.hash == "" then fakeHash else r.hash; }
+            else if r.sha256 or "" != "" then
+              { inherit (r) sha256; }
+            else
+              warn "Release `hash` not explicitly set, defaulting to `lib.fakeHash`" { hash = fakeHash; }
+          );
+      in
+      {
+        version = rv.version or v;
+        src =
+          rv.src or (fetcher (
+            location
+            // {
+              rev = releaseRev v;
+              artifact = releaseArtifact v;
+            }
+            // rv
+          ));
+      };
+  }
+  {
+    case = isString;
+    out =
+      let
+        splitted = filter isString (split ":" arg);
+        rev = last splitted;
+        has-owner = length splitted > 1;
+        version = "dev";
+      in
+      {
+        inherit version;
+        src = fetcher (
+          location // { inherit rev; } // (optionalAttrs has-owner { owner = head splitted; })
+        );
+      };
+  }
+  {
+    case = isAttrs;
+    out = {
+      version = arg.version or "dev";
+      src = (arg.fetcher or fetcher) (location // (arg.location or { }));
+    };
+  }
+  {
+    case = isPath;
+    out = {
+      version = "dev";
+      src = builtins.path {
+        path = arg;
+        name = location.name or "source";
+      };
+    };
+  }
+] (throw "not a valid source description")
diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
index 76bf3682c5bc..bd751ed9d7fd 100644
--- a/pkgs/development/coq-modules/coq-elpi/default.nix
+++ b/pkgs/development/coq-modules/coq-elpi/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  mkCoqDerivation,
+  mkRocqDerivation,
   which,
   dune,
   coq,
@@ -34,7 +34,9 @@ let
   propagatedBuildInputs_wo_elpi = [
     coq.ocamlPackages.findlib
   ];
-  derivation = mkCoqDerivation.override { dune = dune.override { version = "3.21.1"; }; } {
+  derivation = mkRocqDerivation.override { dune = dune.override { version = "3.21.1"; }; } {
+    useCoq = true;
+    namePrefix = [ "coq" ];
     pname = "elpi";
     repo = "coq-elpi";
     owner = "LPCIC";
diff --git a/pkgs/development/coq-modules/stalmarck/default.nix b/pkgs/development/coq-modules/stalmarck/default.nix
index 5bcdffbfa9c8..50eea900a422 100644
--- a/pkgs/development/coq-modules/stalmarck/default.nix
+++ b/pkgs/development/coq-modules/stalmarck/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  mkCoqDerivation,
+  mkRocqDerivation,
   dune,
   coq,
   stdlib,
@@ -39,7 +39,9 @@ let
         else
           "A two-level approach to prove tautologies using Stålmarck's algorithm in Coq.";
     in
-    mkCoqDerivation.override { dune = dune.override { version = "3.21.1"; }; } {
+    mkRocqDerivation.override { dune = dune.override { version = "3.21.1"; }; } {
+      useCoq = true;
+      namePrefix = [ "coq" ];
       inherit
         version
         pname
diff --git a/pkgs/development/coq-modules/vscoq-language-server/default.nix b/pkgs/development/coq-modules/vscoq-language-server/default.nix
index b20d6961eb7a..af1106de9f03 100644
--- a/pkgs/development/coq-modules/vscoq-language-server/default.nix
+++ b/pkgs/development/coq-modules/vscoq-language-server/default.nix
@@ -82,7 +82,7 @@ ocamlPackages.buildDunePackage {
     license = lib.licenses.mit;
   }
   // lib.optionalAttrs (fetched.broken or false) {
-    coqFilter = true;
+    rocqFilter = true;
     broken = true;
   };
 }
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index a93fb26666c9..ebe42498e38a 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -27,14 +27,14 @@ let
     self: coq:
     let
       callPackage = self.callPackage;
-      coqPackages = self // {
+      rocqPackages = self // {
         recurseForDerivations = false;
       };
     in
     {
-      inherit coqPackages lib;
+      inherit rocqPackages lib;
 
-      metaFetch = import ../build-support/coq/meta-fetch/default.nix {
+      metaFetch = import ../build-support/rocq/meta-fetch/default.nix {
         inherit
           lib
           stdenv
@@ -42,7 +42,16 @@ let
           fetchurl
           ;
       };
-      mkCoqDerivation = lib.makeOverridable (callPackage ../build-support/coq { });
+      mkRocqDerivation = lib.makeOverridable (callPackage ../build-support/rocq { });
+      mkCoqDerivation =
+        args:
+        self.mkRocqDerivation (
+          {
+            useCoq = true;
+            namePrefix = [ "coq" ];
+          }
+          // args
+        );
 
       coq = coq.overrideAttrs (oldAttrs: {
         passthru = (oldAttrs.passthru or { }) // {
@@ -286,7 +295,7 @@ let
         let
           v = set.${name} or null;
         in
-        lib.optional (!v.meta.coqFilter or false) (
+        lib.optional (!v.meta.rocqFilter or false) (
           lib.nameValuePair name (
             if lib.isAttrs v && v.recurseForDerivations or false then filterCoqPackages v else v
           )
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 28b980f6dbfc..7b48e4d73079 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -26,7 +26,7 @@ let
         recurseForDerivations = false;
       };
 
-      metaFetch = import ../build-support/coq/meta-fetch/default.nix {
+      metaFetch = import ../build-support/rocq/meta-fetch/default.nix {
         inherit
           lib
           stdenv
