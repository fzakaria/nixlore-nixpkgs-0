From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/59] octavePackages: add top-level by-name caller, add README.md
Date: Fri, 10 Apr 2026 00:40:22 +0000
Message-ID: <508480.patch.e6b9662a2a77@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/e6b9662a2a7791d85761ac01b8b097f73b2a8b15
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/by-name/README.md          |  21 ++
 pkgs/top-level/octave-packages.nix            | 268 +++++++++---------
 2 files changed, 157 insertions(+), 132 deletions(-)
 create mode 100755 pkgs/development/octave-modules/by-name/README.md

diff --git a/pkgs/development/octave-modules/by-name/README.md b/pkgs/development/octave-modules/by-name/README.md
new file mode 100755
index 000000000000..2eeaacb05b88
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/README.md
@@ -0,0 +1,21 @@
+# Name-based Octave package directories
+
+The structure of this directory is identical to the one described in
+[/pkgs/by-name/README.md](../../../by-name/README.md).
+The only difference is the scope:
+
+```nix
+{
+  lib,
+  # You can get OctavePackages attributes directly
+  buildOctavePackage,
+  io,
+}:
+
+buildOctavePackage {
+  # ...
+  requiredOctavePackages = [
+    io
+  ];
+}
+```
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 08dc904487d3..45c147371616 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -25,205 +25,209 @@ let
   inherit (lib)
     catAttrs
     concatLists
+    extends
     filter
     makeScope
     unique
     ;
+  autoCalledPackages = import ./by-name-overlay.nix ../development/octave-modules/by-name;
 in
 
 makeScope newScope (
-  self:
-  let
-    callPackage = self.callPackage;
-
-    buildOctavePackage = callPackage ../development/interpreters/octave/build-octave-package.nix {
-      inherit lib stdenv;
-      inherit octave;
-      inherit computeRequiredOctavePackages;
-    };
-
-    # Given a list of required Octave package derivations, get a list of
-    # ALL required Octave packages needed for the ones specified to run.
-    computeRequiredOctavePackages =
-      drvs:
-      let
-        # Check whether a derivation is an octave package
-        hasOctavePackage = drv: drv ? isOctavePackage;
-        packages = filter hasOctavePackage drvs;
-      in
-      unique (packages ++ concatLists (catAttrs "requiredOctavePackages" packages));
-
-  in
-  {
-
-    inherit buildOctavePackage computeRequiredOctavePackages;
-
-    inherit (callPackage ../development/interpreters/octave/hooks { })
-      writeRequiredOctavePackagesHook
-      ;
+  extends autoCalledPackages (
+    self:
+    let
+      callPackage = self.callPackage;
+
+      buildOctavePackage = callPackage ../development/interpreters/octave/build-octave-package.nix {
+        inherit lib stdenv;
+        inherit octave;
+        inherit computeRequiredOctavePackages;
+      };
+
+      # Given a list of required Octave package derivations, get a list of
+      # ALL required Octave packages needed for the ones specified to run.
+      computeRequiredOctavePackages =
+        drvs:
+        let
+          # Check whether a derivation is an octave package
+          hasOctavePackage = drv: drv ? isOctavePackage;
+          packages = filter hasOctavePackage drvs;
+        in
+        unique (packages ++ concatLists (catAttrs "requiredOctavePackages" packages));
+
+    in
+    {
+
+      inherit buildOctavePackage computeRequiredOctavePackages;
+
+      inherit (callPackage ../development/interpreters/octave/hooks { })
+        writeRequiredOctavePackagesHook
+        ;
 
-    arduino = callPackage ../development/octave-modules/arduino {
-      inherit (pkgs) arduino-core-unwrapped;
-    };
+      arduino = callPackage ../development/octave-modules/arduino {
+        inherit (pkgs) arduino-core-unwrapped;
+      };
 
-    audio = callPackage ../development/octave-modules/audio { };
+      audio = callPackage ../development/octave-modules/audio { };
 
-    bim = callPackage ../development/octave-modules/bim { };
+      bim = callPackage ../development/octave-modules/bim { };
 
-    bsltl = callPackage ../development/octave-modules/bsltl { };
+      bsltl = callPackage ../development/octave-modules/bsltl { };
 
-    cgi = callPackage ../development/octave-modules/cgi { };
+      cgi = callPackage ../development/octave-modules/cgi { };
 
-    communications = callPackage ../development/octave-modules/communications { };
+      communications = callPackage ../development/octave-modules/communications { };
 
-    control = callPackage ../development/octave-modules/control { };
+      control = callPackage ../development/octave-modules/control { };
 
-    data-smoothing = callPackage ../development/octave-modules/data-smoothing { };
+      data-smoothing = callPackage ../development/octave-modules/data-smoothing { };
 
-    database = callPackage ../development/octave-modules/database { };
+      database = callPackage ../development/octave-modules/database { };
 
-    dataframe = callPackage ../development/octave-modules/dataframe { };
+      dataframe = callPackage ../development/octave-modules/dataframe { };
 
-    datatypes = callPackage ../development/octave-modules/datatypes { };
+      datatypes = callPackage ../development/octave-modules/datatypes { };
 
-    dicom = callPackage ../development/octave-modules/dicom { };
+      dicom = callPackage ../development/octave-modules/dicom { };
 
-    divand = callPackage ../development/octave-modules/divand { };
+      divand = callPackage ../development/octave-modules/divand { };
 
-    doctest = callPackage ../development/octave-modules/doctest { };
+      doctest = callPackage ../development/octave-modules/doctest { };
 
-    econometrics = callPackage ../development/octave-modules/econometrics { };
+      econometrics = callPackage ../development/octave-modules/econometrics { };
 
-    fits = callPackage ../development/octave-modules/fits { };
+      fits = callPackage ../development/octave-modules/fits { };
 
-    financial = callPackage ../development/octave-modules/financial { };
+      financial = callPackage ../development/octave-modules/financial { };
 
-    fpl = callPackage ../development/octave-modules/fpl { };
+      fpl = callPackage ../development/octave-modules/fpl { };
 
-    fuzzy-logic-toolkit = callPackage ../development/octave-modules/fuzzy-logic-toolkit { };
+      fuzzy-logic-toolkit = callPackage ../development/octave-modules/fuzzy-logic-toolkit { };
 
-    ga = callPackage ../development/octave-modules/ga { };
+      ga = callPackage ../development/octave-modules/ga { };
 
-    general = callPackage ../development/octave-modules/general {
-      nettle = pkgs.nettle;
-    };
+      general = callPackage ../development/octave-modules/general {
+        nettle = pkgs.nettle;
+      };
 
-    generate_html = callPackage ../development/octave-modules/generate_html { };
+      generate_html = callPackage ../development/octave-modules/generate_html { };
 
-    geometry = callPackage ../development/octave-modules/geometry { };
+      geometry = callPackage ../development/octave-modules/geometry { };
 
-    gsl = callPackage ../development/octave-modules/gsl {
-      inherit (pkgs) gsl;
-    };
+      gsl = callPackage ../development/octave-modules/gsl {
+        inherit (pkgs) gsl;
+      };
 
-    image = callPackage ../development/octave-modules/image {
-      inherit (pkgs)
-        mesa
-        gnuplot
-        makeFontsConf
-        writableTmpDirAsHomeHook
-        ;
-    };
+      image = callPackage ../development/octave-modules/image {
+        inherit (pkgs)
+          mesa
+          gnuplot
+          makeFontsConf
+          writableTmpDirAsHomeHook
+          ;
+      };
 
-    image-acquisition = callPackage ../development/octave-modules/image-acquisition { };
+      image-acquisition = callPackage ../development/octave-modules/image-acquisition { };
 
-    instrument-control = callPackage ../development/octave-modules/instrument-control { };
+      instrument-control = callPackage ../development/octave-modules/instrument-control { };
 
-    io = callPackage ../development/octave-modules/io {
-      inherit (octave) enableJava;
-    };
+      io = callPackage ../development/octave-modules/io {
+        inherit (octave) enableJava;
+      };
 
-    interval = callPackage ../development/octave-modules/interval { };
+      interval = callPackage ../development/octave-modules/interval { };
 
-    linear-algebra = callPackage ../development/octave-modules/linear-algebra { };
+      linear-algebra = callPackage ../development/octave-modules/linear-algebra { };
 
-    lssa = callPackage ../development/octave-modules/lssa { };
+      lssa = callPackage ../development/octave-modules/lssa { };
 
-    ltfat = callPackage ../development/octave-modules/ltfat {
-      inherit (octave)
-        fftw
-        fftwSinglePrec
-        portaudio
-        jdk
-        ;
-      inherit (pkgs) fftwFloat fftwLongDouble;
-    };
+      ltfat = callPackage ../development/octave-modules/ltfat {
+        inherit (octave)
+          fftw
+          fftwSinglePrec
+          portaudio
+          jdk
+          ;
+        inherit (pkgs) fftwFloat fftwLongDouble;
+      };
 
-    mapping = callPackage ../development/octave-modules/mapping { };
+      mapping = callPackage ../development/octave-modules/mapping { };
 
-    matgeom = callPackage ../development/octave-modules/matgeom { };
+      matgeom = callPackage ../development/octave-modules/matgeom { };
 
-    miscellaneous = callPackage ../development/octave-modules/miscellaneous { };
+      miscellaneous = callPackage ../development/octave-modules/miscellaneous { };
 
-    msh = callPackage ../development/octave-modules/msh {
-      # PLACEHOLDER until ravenjoad gets dolfin packaged.
-      dolfin = null;
-    };
+      msh = callPackage ../development/octave-modules/msh {
+        # PLACEHOLDER until ravenjoad gets dolfin packaged.
+        dolfin = null;
+      };
 
-    mvn = callPackage ../development/octave-modules/mvn { };
+      mvn = callPackage ../development/octave-modules/mvn { };
 
-    nan = callPackage ../development/octave-modules/nan { };
+      nan = callPackage ../development/octave-modules/nan { };
 
-    ncarray = callPackage ../development/octave-modules/ncarray { };
+      ncarray = callPackage ../development/octave-modules/ncarray { };
 
-    netcdf = callPackage ../development/octave-modules/netcdf {
-      inherit (pkgs) netcdf;
-    };
+      netcdf = callPackage ../development/octave-modules/netcdf {
+        inherit (pkgs) netcdf;
+      };
 
-    nurbs = callPackage ../development/octave-modules/nurbs { };
+      nurbs = callPackage ../development/octave-modules/nurbs { };
 
-    ocl = callPackage ../development/octave-modules/ocl { };
+      ocl = callPackage ../development/octave-modules/ocl { };
 
-    octclip = callPackage ../development/octave-modules/octclip { };
+      octclip = callPackage ../development/octave-modules/octclip { };
 
-    octproj = callPackage ../development/octave-modules/octproj { };
+      octproj = callPackage ../development/octave-modules/octproj { };
 
-    optics = callPackage ../development/octave-modules/optics { };
+      optics = callPackage ../development/octave-modules/optics { };
 
-    optim = callPackage ../development/octave-modules/optim { };
+      optim = callPackage ../development/octave-modules/optim { };
 
-    optiminterp = callPackage ../development/octave-modules/optiminterp { };
+      optiminterp = callPackage ../development/octave-modules/optiminterp { };
 
-    quaternion = callPackage ../development/octave-modules/quaternion { };
+      quaternion = callPackage ../development/octave-modules/quaternion { };
 
-    queueing = callPackage ../development/octave-modules/queueing { };
+      queueing = callPackage ../development/octave-modules/queueing { };
 
-    signal = callPackage ../development/octave-modules/signal { };
+      signal = callPackage ../development/octave-modules/signal { };
 
-    sockets = callPackage ../development/octave-modules/sockets { };
+      sockets = callPackage ../development/octave-modules/sockets { };
 
-    stk = callPackage ../development/octave-modules/stk { };
+      stk = callPackage ../development/octave-modules/stk { };
 
-    splines = callPackage ../development/octave-modules/splines { };
+      splines = callPackage ../development/octave-modules/splines { };
 
-    statistics = callPackage ../development/octave-modules/statistics { };
+      statistics = callPackage ../development/octave-modules/statistics { };
 
-    strings = callPackage ../development/octave-modules/strings { };
+      strings = callPackage ../development/octave-modules/strings { };
 
-    struct = callPackage ../development/octave-modules/struct { };
+      struct = callPackage ../development/octave-modules/struct { };
 
-    symbolic = callPackage ../development/octave-modules/symbolic {
-      inherit (octave) python;
-    };
+      symbolic = callPackage ../development/octave-modules/symbolic {
+        inherit (octave) python;
+      };
 
-    tsa = callPackage ../development/octave-modules/tsa { };
+      tsa = callPackage ../development/octave-modules/tsa { };
 
-    video = callPackage ../development/octave-modules/video { };
+      video = callPackage ../development/octave-modules/video { };
 
-    windows = callPackage ../development/octave-modules/windows { };
+      windows = callPackage ../development/octave-modules/windows { };
 
-    zeromq = callPackage ../development/octave-modules/zeromq {
-      inherit (pkgs) zeromq autoreconfHook;
-    };
+      zeromq = callPackage ../development/octave-modules/zeromq {
+        inherit (pkgs) zeromq autoreconfHook;
+      };
 
-  }
-  // lib.optionalAttrs config.allowAliases {
-    fem-fenics = throw "octavePackages.fem-fenics has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
-    level-set = throw "octavePackages.level-set has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
-    parallel = throw "octavePackages.parallel has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
-    sparsersb = throw "octavePackages.sparsersb has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
-    tisean = throw "octavePackages.tisean has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
-    vibes = throw "octavePackages.vibes has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
-    vrml = throw "octavePackages.vrml has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
-  }
+    }
+    // lib.optionalAttrs config.allowAliases {
+      fem-fenics = throw "octavePackages.fem-fenics has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
+      level-set = throw "octavePackages.level-set has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
+      parallel = throw "octavePackages.parallel has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
+      sparsersb = throw "octavePackages.sparsersb has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
+      tisean = throw "octavePackages.tisean has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
+      vibes = throw "octavePackages.vibes has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
+      vrml = throw "octavePackages.vrml has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
+    }
+  )
 )
