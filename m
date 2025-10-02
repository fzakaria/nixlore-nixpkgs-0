From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] erlang: switch to imports for versions and simplify overriding
Date: Thu, 02 Oct 2025 16:50:28 +0000
Message-ID: <448033.patch.5ca27385116c@nixpkgs.nixlore.dev>
In-Reply-To: <448033@nixpkgs.nixlore.dev>
References: <448033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448033/commits/5ca27385116c083b3538407ca75d6e3df8a54425
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/lib.nix         |  16 +-
 pkgs/development/interpreters/erlang/26.nix   |   6 +-
 pkgs/development/interpreters/erlang/27.nix   |   6 +-
 pkgs/development/interpreters/erlang/28.nix   |   6 +-
 .../interpreters/erlang/generic-builder.nix   | 169 +++++++++---------
 pkgs/top-level/beam-packages.nix              |   7 -
 6 files changed, 100 insertions(+), 110 deletions(-)

diff --git a/pkgs/development/beam-modules/lib.nix b/pkgs/development/beam-modules/lib.nix
index 282d40170761..368e6163daa9 100644
--- a/pkgs/development/beam-modules/lib.nix
+++ b/pkgs/development/beam-modules/lib.nix
@@ -34,25 +34,21 @@ rec {
   callErlang =
     drv: args:
     let
-      builder = callPackage ../../development/interpreters/erlang/generic-builder.nix args;
+      genericBuilder =
+        versionArgs: import ../../development/interpreters/erlang/generic-builder.nix (versionArgs // args);
     in
-    callPackage drv {
-      mkDerivation = pkgs.makeOverridable builder;
-    };
+    pkgs.callPackage (import drv genericBuilder) { };
 
   /*
     Uses generic-builder to evaluate provided drv containing Elixir version
     specific data.
 
-    drv: package containing version-specific args;
-    builder: generic builder for all Erlang versions;
+    drv: file containing version-specific args;
+    genericBuilder: generic builder for all Erlang versions;
     args: arguments merged into version-specific args, used mostly to customize
-          dependencies;
+          high level options;
 
     Arguments passed to the generic-builder are overridable.
-
-    Please note that "mkDerivation" defined here is the one called from 1.4.nix
-    and similar files.
   */
   callElixir =
     drv: args:
diff --git a/pkgs/development/interpreters/erlang/26.nix b/pkgs/development/interpreters/erlang/26.nix
index 30e891baba29..c5b66de84d69 100644
--- a/pkgs/development/interpreters/erlang/26.nix
+++ b/pkgs/development/interpreters/erlang/26.nix
@@ -1,6 +1,6 @@
-{ mkDerivation }:
+genericBuilder:
 
-mkDerivation {
+genericBuilder {
   version = "26.2.5.15";
-  sha256 = "sha256-D2JfB7D9mhbmYvJfjSMbcdNrlYNWa/BfqAeqsbjTZlE=";
+  hash = "sha256-D2JfB7D9mhbmYvJfjSMbcdNrlYNWa/BfqAeqsbjTZlE=";
 }
diff --git a/pkgs/development/interpreters/erlang/27.nix b/pkgs/development/interpreters/erlang/27.nix
index ee6baf22b471..d51bc6a76572 100644
--- a/pkgs/development/interpreters/erlang/27.nix
+++ b/pkgs/development/interpreters/erlang/27.nix
@@ -1,6 +1,6 @@
-{ mkDerivation }:
+genericBuilder:
 
-mkDerivation {
+genericBuilder {
   version = "27.3.4.3";
-  sha256 = "sha256-p4M1PPrbpNq6la4kgTTCOa2f5/oYxNwMaSi59mhlM4o=";
+  hash = "sha256-p4M1PPrbpNq6la4kgTTCOa2f5/oYxNwMaSi59mhlM4o=";
 }
diff --git a/pkgs/development/interpreters/erlang/28.nix b/pkgs/development/interpreters/erlang/28.nix
index 8770a72299b0..46e8455afea0 100644
--- a/pkgs/development/interpreters/erlang/28.nix
+++ b/pkgs/development/interpreters/erlang/28.nix
@@ -1,6 +1,6 @@
-{ mkDerivation }:
+genericBuilder:
 
-mkDerivation {
+genericBuilder {
   version = "28.1";
-  sha256 = "sha256-rR31Zj7c2eNf608HhLNlrGnVQN/Nymug6EcPfeNHfqk=";
+  hash = "sha256-rR31Zj7c2eNf608HhLNlrGnVQN/Nymug6EcPfeNHfqk=";
 }
diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 45574267e7a4..4b38d0d1ed20 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -1,89 +1,97 @@
 {
-  lib,
-  stdenv,
+  # options set through beam-packages
+  # systemd support for epmd only
+  systemdSupport ? null,
+  wxSupport ? true,
+
+  # options set by version specific files, e.g. 28.nix
+  version,
+  hash ? null,
+
+}:
+{
+  # overridable options
+  enableDebugInfo ? false,
+  enableHipe ? true,
+  enableKernelPoll ? true,
+  enableSmpSupport ? true,
+  enableThreads ? true,
+  javacSupport ? false,
+  odbcSupport ? false,
+  parallelBuild ? true,
+
   fetchFromGitHub,
-  makeWrapper,
   gawk,
   gnum4,
   gnused,
+  lib,
+  libGL,
+  libGLU,
   libxml2,
   libxslt,
+  makeWrapper,
   ncurses,
   nix-update-script,
+  openjdk11,
   openssl,
   perl,
   runtimeShell,
-  openjdk11 ? null, # javacSupport
-  unixODBC ? null, # odbcSupport
-  libGL ? null,
-  libGLU ? null,
-  wxGTK ? null,
-  xorg ? null,
-  parallelBuild ? false,
+  stdenv,
   systemd,
-  wxSupport ? true,
-  # systemd support for epmd
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  unixODBC,
   wrapGAppsHook3,
+  wxGTK32,
+  xorg,
   zlib,
 }:
-{
-  baseName ? "erlang",
-  version,
-  sha256 ? null,
-  tag ? "OTP-${version}",
-  src ? fetchFromGitHub {
-    inherit tag sha256;
-    owner = "erlang";
-    repo = "otp";
-  },
-  enableHipe ? true,
-  enableDebugInfo ? false,
-  enableThreads ? true,
-  enableSmpSupport ? true,
-  enableKernelPoll ? true,
-  javacSupport ? false,
-  javacPackages ? [ openjdk11 ],
-  odbcSupport ? false,
-  odbcPackages ? [ unixODBC ],
-  opensslPackage ? openssl,
-  wxPackages ? [
-    libGL
-    libGLU
-    wxGTK
-    xorg.libX11
-    wrapGAppsHook3
-  ],
-}:
-
-assert
-  wxSupport
-  -> (
-    if stdenv.hostPlatform.isDarwin then
-      wxGTK != null
-    else
-      libGL != null && libGLU != null && wxGTK != null && xorg != null
-  );
-
-assert odbcSupport -> unixODBC != null;
-assert javacSupport -> openjdk11 != null;
-
 let
   inherit (lib)
     optional
     optionals
     optionalString
     ;
-  wxPackages2 = if stdenv.hostPlatform.isDarwin then [ wxGTK ] else wxPackages;
+
+  wxPackages2 =
+    if stdenv.hostPlatform.isDarwin then
+      [ wxGTK32 ]
+    else
+      [
+        libGL
+        libGLU
+        wxGTK32
+        xorg.libX11
+        wrapGAppsHook3
+      ];
 
   major = builtins.head (builtins.splitVersion version);
+
+  enableSystemd =
+    if (systemdSupport == null) then
+      lib.meta.availableOn stdenv.hostPlatform systemd
+    else
+      systemdSupport;
+
+  runtimePath = lib.makeBinPath [
+    gawk
+    gnused
+  ];
 in
 stdenv.mkDerivation {
-  pname = "${baseName}" + optionalString javacSupport "_javac" + optionalString odbcSupport "_odbc";
+  pname = "erlang" + optionalString javacSupport "_javac" + optionalString odbcSupport "_odbc";
+  inherit version;
 
-  inherit src version;
+  src = fetchFromGitHub {
+    owner = "erlang";
+    repo = "otp";
+    tag = "OTP-${version}";
+    inherit hash;
+  };
 
-  LANG = "C.UTF-8";
+  env = {
+    # only build man pages and shell/IDE docs
+    DOC_TARGETS = "man chunks";
+    LANG = "C.UTF-8";
+  };
 
   nativeBuildInputs = [
     makeWrapper
@@ -93,20 +101,20 @@ stdenv.mkDerivation {
     libxml2
   ];
 
-  env = {
-    # only build man pages and shell/IDE docs
-    DOC_TARGETS = "man chunks";
-  };
-
   buildInputs = [
     ncurses
-    opensslPackage
+    openssl
     zlib
   ]
   ++ optionals wxSupport wxPackages2
-  ++ optionals odbcSupport odbcPackages
-  ++ optionals javacSupport javacPackages
-  ++ optional systemdSupport systemd;
+  ++ optionals odbcSupport [ unixODBC ]
+  ++ optionals javacSupport [ openjdk11 ]
+  ++ optionals enableSystemd [ systemd ];
+
+  # disksup requires a shell
+  postPatch = ''
+    substituteInPlace lib/os_mon/src/disksup.erl --replace-fail '"sh ' '"${runtimeShell} '
+  '';
 
   debugInfo = enableDebugInfo;
 
@@ -114,9 +122,9 @@ stdenv.mkDerivation {
   enableParallelBuilding = parallelBuild;
 
   configureFlags = [
-    "--with-ssl=${lib.getOutput "out" opensslPackage}"
+    "--with-ssl=${lib.getOutput "out" openssl}"
+    "--with-ssl-incl=${lib.getDev openssl}"
   ]
-  ++ [ "--with-ssl-incl=${lib.getDev opensslPackage}" ] # This flag was introduced in R24
   ++ optional enableThreads "--enable-threads"
   ++ optional enableSmpSupport "--enable-smp-support"
   ++ optional enableKernelPoll "--enable-kernel-poll"
@@ -124,28 +132,21 @@ stdenv.mkDerivation {
   ++ optional javacSupport "--with-javac"
   ++ optional odbcSupport "--with-odbc=${unixODBC}"
   ++ optional wxSupport "--enable-wx"
-  ++ optional systemdSupport "--enable-systemd"
+  ++ optional enableSystemd "--enable-systemd"
   ++ optional stdenv.hostPlatform.isDarwin "--enable-darwin-64bit"
   # make[3]: *** [yecc.beam] Segmentation fault: 11
   ++ optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) "--disable-jit";
 
-  installPhase = ''
-    runHook preInstall
-
-    make install
-    make install-docs
+  installTargets = [
+    "install"
+    "install-docs"
+  ];
 
+  postInstall = ''
     ln -sv $out/lib/erlang/lib/erl_interface*/bin/erl_call $out/bin/erl_call
 
-    wrapProgram $out/lib/erlang/bin/erl --prefix PATH ":" "${gnused}/bin/"
-    wrapProgram $out/lib/erlang/bin/start_erl --prefix PATH ":" "${
-      lib.makeBinPath [
-        gnused
-        gawk
-      ]
-    }"
-
-    runHook postInstall
+    wrapProgram $out/lib/erlang/bin/erl --prefix PATH ":" "${runtimePath}"
+    wrapProgram $out/lib/erlang/bin/start_erl --prefix PATH ":" "${runtimePath}"
   '';
 
   passthru = {
diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index 79dc9d8077cb..e61045c98bcd 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -2,7 +2,6 @@
   lib,
   beam,
   callPackage,
-  wxGTK32,
   stdenv,
   wxSupport ? true,
   systemd,
@@ -29,20 +28,14 @@ in
     # Three versions are supported according to https://github.com/erlang/otp/security
 
     erlang_28 = self.beamLib.callErlang ../development/interpreters/erlang/28.nix {
-      wxGTK = wxGTK32;
-      parallelBuild = true;
       inherit wxSupport systemdSupport;
     };
 
     erlang_27 = self.beamLib.callErlang ../development/interpreters/erlang/27.nix {
-      wxGTK = wxGTK32;
-      parallelBuild = true;
       inherit wxSupport systemdSupport;
     };
 
     erlang_26 = self.beamLib.callErlang ../development/interpreters/erlang/26.nix {
-      wxGTK = wxGTK32;
-      parallelBuild = true;
       inherit wxSupport systemdSupport;
     };
 
