From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] erlang: remove overriding of phases
Date: Thu, 02 Oct 2025 16:50:26 +0000
Message-ID: <448033.patch.b73c854d3b15@nixpkgs.nixlore.dev>
In-Reply-To: <448033@nixpkgs.nixlore.dev>
References: <448033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448033/commits/b73c854d3b15cc2c90aee4f00570a7a3816b5d92
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

idiomatic should be to use overrideAttrs for those who need it.
---
 .../interpreters/erlang/generic-builder.nix   | 274 +++++++-----------
 1 file changed, 104 insertions(+), 170 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 0ba459dd3178..0b0d991554f0 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -54,29 +54,6 @@
     xorg.libX11
     wrapGAppsHook3
   ],
-  preUnpack ? "",
-  postUnpack ? "",
-  patches ? [ ],
-  patchPhase ? "",
-  prePatch ? "",
-  postPatch ? "",
-  configureFlags ? [ ],
-  configurePhase ? "",
-  preConfigure ? "",
-  postConfigure ? "",
-  buildPhase ? "",
-  preBuild ? "",
-  postBuild ? "",
-  installPhase ? "",
-  preInstall ? "",
-  postInstall ? "",
-  checkPhase ? "",
-  preCheck ? "",
-  postCheck ? "",
-  fixupPhase ? "",
-  preFixup ? "",
-  postFixup ? "",
-  meta ? { },
 }:
 
 assert
@@ -95,159 +72,116 @@ let
   inherit (lib)
     optional
     optionals
-    optionalAttrs
     optionalString
     ;
   wxPackages2 = if stdenv.hostPlatform.isDarwin then [ wxGTK ] else wxPackages;
 
   major = builtins.head (builtins.splitVersion version);
 in
-stdenv.mkDerivation (
-  {
-    # name is used instead of pname to
-    # - not have to pass pnames as argument
-    # - have a separate pname for erlang (main module)
-    name =
-      "${baseName}"
-      + optionalString javacSupport "_javac"
-      + optionalString odbcSupport "_odbc"
-      + "-${version}";
-
-    inherit src version;
-
-    LANG = "C.UTF-8";
-
-    nativeBuildInputs = [
-      makeWrapper
-      perl
-      gnum4
-      libxslt
-      libxml2
-    ];
-
-    env = {
-      # only build man pages and shell/IDE docs
-      DOC_TARGETS = "man chunks";
+stdenv.mkDerivation {
+  # name is used instead of pname to
+  # - not have to pass pnames as argument
+  # - have a separate pname for erlang (main module)
+  name =
+    "${baseName}"
+    + optionalString javacSupport "_javac"
+    + optionalString odbcSupport "_odbc"
+    + "-${version}";
+
+  inherit src version;
+
+  LANG = "C.UTF-8";
+
+  nativeBuildInputs = [
+    makeWrapper
+    perl
+    gnum4
+    libxslt
+    libxml2
+  ];
+
+  env = {
+    # only build man pages and shell/IDE docs
+    DOC_TARGETS = "man chunks";
+  };
+
+  buildInputs = [
+    ncurses
+    opensslPackage
+    zlib
+  ]
+  ++ optionals wxSupport wxPackages2
+  ++ optionals odbcSupport odbcPackages
+  ++ optionals javacSupport javacPackages
+  ++ optional systemdSupport systemd;
+
+  debugInfo = enableDebugInfo;
+
+  # On some machines, parallel build reliably crashes on `GEN    asn1ct_eval_ext.erl` step
+  enableParallelBuilding = parallelBuild;
+
+  configureFlags = [
+    "--with-ssl=${lib.getOutput "out" opensslPackage}"
+  ]
+  ++ [ "--with-ssl-incl=${lib.getDev opensslPackage}" ] # This flag was introduced in R24
+  ++ optional enableThreads "--enable-threads"
+  ++ optional enableSmpSupport "--enable-smp-support"
+  ++ optional enableKernelPoll "--enable-kernel-poll"
+  ++ optional enableHipe "--enable-hipe"
+  ++ optional javacSupport "--with-javac"
+  ++ optional odbcSupport "--with-odbc=${unixODBC}"
+  ++ optional wxSupport "--enable-wx"
+  ++ optional systemdSupport "--enable-systemd"
+  ++ optional stdenv.hostPlatform.isDarwin "--enable-darwin-64bit"
+  # make[3]: *** [yecc.beam] Segmentation fault: 11
+  ++ optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) "--disable-jit";
+
+  installPhase = ''
+    runHook preInstall
+
+    make install
+    make install-docs
+
+    ln -sv $out/lib/erlang/lib/erl_interface*/bin/erl_call $out/bin/erl_call
+
+    wrapProgram $out/lib/erlang/bin/erl --prefix PATH ":" "${gnused}/bin/"
+    wrapProgram $out/lib/erlang/bin/start_erl --prefix PATH ":" "${
+      lib.makeBinPath [
+        gnused
+        gawk
+      ]
+    }"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "OTP-(${major}.*)"
+        "--override-filename"
+        "pkgs/development/interpreters/erlang/${major}.nix"
+      ];
     };
-
-    buildInputs = [
-      ncurses
-      opensslPackage
-      zlib
-    ]
-    ++ optionals wxSupport wxPackages2
-    ++ optionals odbcSupport odbcPackages
-    ++ optionals javacSupport javacPackages
-    ++ optional systemdSupport systemd;
-
-    debugInfo = enableDebugInfo;
-
-    # On some machines, parallel build reliably crashes on `GEN    asn1ct_eval_ext.erl` step
-    enableParallelBuilding = parallelBuild;
-
-    postPatch = ''
-      patchShebangs make
-
-      ${postPatch}
-    ''
-    + optionalString (lib.versionOlder "25" version) ''
-      substituteInPlace lib/os_mon/src/disksup.erl \
-        --replace-fail '"sh ' '"${runtimeShell} '
-    '';
-
-    configureFlags = [
-      "--with-ssl=${lib.getOutput "out" opensslPackage}"
-    ]
-    ++ [ "--with-ssl-incl=${lib.getDev opensslPackage}" ] # This flag was introduced in R24
-    ++ optional enableThreads "--enable-threads"
-    ++ optional enableSmpSupport "--enable-smp-support"
-    ++ optional enableKernelPoll "--enable-kernel-poll"
-    ++ optional enableHipe "--enable-hipe"
-    ++ optional javacSupport "--with-javac"
-    ++ optional odbcSupport "--with-odbc=${unixODBC}"
-    ++ optional wxSupport "--enable-wx"
-    ++ optional systemdSupport "--enable-systemd"
-    ++ optional stdenv.hostPlatform.isDarwin "--enable-darwin-64bit"
-    # make[3]: *** [yecc.beam] Segmentation fault: 11
-    ++ optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) "--disable-jit"
-    ++ configureFlags;
-
-    # install-docs will generate and install manpages and html docs
-    # (PDFs are generated only when fop is available).
-    installTargets = [
-      "install"
-      "install-docs"
-    ];
-
-    postInstall = ''
-      ln -s $out/lib/erlang/lib/erl_interface*/bin/erl_call $out/bin/erl_call
-
-      ${postInstall}
+  };
+
+  meta = {
+    homepage = "https://www.erlang.org/";
+    downloadPage = "https://www.erlang.org/download.html";
+    description = "Programming language used for massively scalable soft real-time systems";
+
+    longDescription = ''
+      Erlang is a programming language used to build massively scalable
+      soft real-time systems with requirements on high availability.
+      Some of its uses are in telecoms, banking, e-commerce, computer
+      telephony and instant messaging. Erlang's runtime system has
+      built-in support for concurrency, distribution and fault
+      tolerance.
     '';
 
-    # Some erlang bin/ scripts run sed and awk
-    postFixup = ''
-      wrapProgram $out/lib/erlang/bin/erl --prefix PATH ":" "${gnused}/bin/"
-      wrapProgram $out/lib/erlang/bin/start_erl --prefix PATH ":" "${
-        lib.makeBinPath [
-          gnused
-          gawk
-        ]
-      }"
-    '';
-
-    passthru = {
-      updateScript = nix-update-script {
-        extraArgs = [
-          "--version-regex"
-          "OTP-(${major}.*)"
-          "--override-filename"
-          "pkgs/development/interpreters/erlang/${major}.nix"
-        ];
-      };
-    };
-
-    meta =
-      with lib;
-      (
-        {
-          homepage = "https://www.erlang.org/";
-          downloadPage = "https://www.erlang.org/download.html";
-          description = "Programming language used for massively scalable soft real-time systems";
-
-          longDescription = ''
-            Erlang is a programming language used to build massively scalable
-            soft real-time systems with requirements on high availability.
-            Some of its uses are in telecoms, banking, e-commerce, computer
-            telephony and instant messaging. Erlang's runtime system has
-            built-in support for concurrency, distribution and fault
-            tolerance.
-          '';
-
-          platforms = platforms.unix;
-          teams = [ teams.beam ];
-          license = licenses.asl20;
-        }
-        // meta
-      );
-  }
-  // optionalAttrs (preUnpack != "") { inherit preUnpack; }
-  // optionalAttrs (postUnpack != "") { inherit postUnpack; }
-  // optionalAttrs (patches != [ ]) { inherit patches; }
-  // optionalAttrs (prePatch != "") { inherit prePatch; }
-  // optionalAttrs (patchPhase != "") { inherit patchPhase; }
-  // optionalAttrs (configurePhase != "") { inherit configurePhase; }
-  // optionalAttrs (preConfigure != "") { inherit preConfigure; }
-  // optionalAttrs (postConfigure != "") { inherit postConfigure; }
-  // optionalAttrs (buildPhase != "") { inherit buildPhase; }
-  // optionalAttrs (preBuild != "") { inherit preBuild; }
-  // optionalAttrs (postBuild != "") { inherit postBuild; }
-  // optionalAttrs (checkPhase != "") { inherit checkPhase; }
-  // optionalAttrs (preCheck != "") { inherit preCheck; }
-  // optionalAttrs (postCheck != "") { inherit postCheck; }
-  // optionalAttrs (installPhase != "") { inherit installPhase; }
-  // optionalAttrs (preInstall != "") { inherit preInstall; }
-  // optionalAttrs (fixupPhase != "") { inherit fixupPhase; }
-  // optionalAttrs (preFixup != "") { inherit preFixup; }
-  // optionalAttrs (postFixup != "") { inherit postFixup; }
-)
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.beam ];
+    license = lib.licenses.asl20;
+  };
+}
