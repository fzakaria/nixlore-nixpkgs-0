From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lfe: simplify to single version support
Date: Wed, 08 Oct 2025 13:35:31 +0000
Message-ID: <449931.patch.4fcb3e00b510@nixpkgs.nixlore.dev>
In-Reply-To: <449931@nixpkgs.nixlore.dev>
References: <449931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449931/commits/4fcb3e00b510b976c9b96a73f936332bef90f2f9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/default.nix     |   3 +-
 pkgs/development/interpreters/lfe/2.1.nix     |   7 -
 pkgs/development/interpreters/lfe/default.nix | 111 +++++++++++++++
 .../interpreters/lfe/generic-builder.nix      | 133 ------------------
 pkgs/top-level/all-packages.nix               |   1 -
 pkgs/top-level/beam-packages.nix              |   1 -
 6 files changed, 112 insertions(+), 144 deletions(-)
 delete mode 100644 pkgs/development/interpreters/lfe/2.1.nix
 create mode 100644 pkgs/development/interpreters/lfe/default.nix
 delete mode 100644 pkgs/development/interpreters/lfe/generic-builder.nix

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index 2c6dd9cc15dc..145c6cc97dba 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -90,8 +90,7 @@ let
 
       elixir-ls = callPackage ./elixir-ls { inherit elixir; };
 
-      lfe = lfe_2_1;
-      lfe_2_1 = lib'.callLFE ../interpreters/lfe/2.1.nix { inherit erlang buildRebar3 buildHex; };
+      lfe = callPackage ../interpreters/lfe { inherit erlang buildRebar3 buildHex; };
 
       livebook = callPackage ./livebook { };
 
diff --git a/pkgs/development/interpreters/lfe/2.1.nix b/pkgs/development/interpreters/lfe/2.1.nix
deleted file mode 100644
index 7ac2d6eef2b5..000000000000
--- a/pkgs/development/interpreters/lfe/2.1.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ mkDerivation }:
-
-mkDerivation {
-  version = "2.1.4";
-  hash = "sha256-mDavRI2it0SrSR0iBItm2MfjI+F/zCy38YSd2KpE0Hs=";
-  maximumOTPVersion = "27";
-}
diff --git a/pkgs/development/interpreters/lfe/default.nix b/pkgs/development/interpreters/lfe/default.nix
new file mode 100644
index 000000000000..0baba8f8e374
--- /dev/null
+++ b/pkgs/development/interpreters/lfe/default.nix
@@ -0,0 +1,111 @@
+{
+  bash,
+  buildHex,
+  buildRebar3,
+  config,
+  coreutils,
+  erlang,
+  fetchFromGitHub,
+  lib,
+  makeWrapper,
+}:
+
+let
+  inherit (lib)
+    assertMsg
+    makeBinPath
+    getVersion
+    versionAtLeast
+    versions
+    ;
+
+  version = "2.1.4";
+  hash = "sha256-mDavRI2it0SrSR0iBItm2MfjI+F/zCy38YSd2KpE0Hs=";
+
+  maximumOTPVersion = "27";
+  mainVersion = versions.major (getVersion erlang);
+  maxAssert = versionAtLeast maximumOTPVersion mainVersion;
+
+  proper = buildHex {
+    name = "proper";
+    version = "1.4.0";
+
+    sha256 = "sha256-GChYQhhb0z772pfRNKXLWgiEOE2zYRn+4OPPpIhWjLs=";
+  };
+
+in
+if !config.allowAliases && !maxAssert then
+  # Don't throw without aliases to not break CI.
+  null
+else
+  assert assertMsg maxAssert ''
+    LFE ${version} is supported on OTP <=${maximumOTPVersion}, not ${mainVersion}.
+  '';
+  buildRebar3 {
+    name = "lfe";
+    inherit version;
+
+    src = fetchFromGitHub {
+      owner = "lfe";
+      repo = "lfe";
+      tag = "v${version}";
+      inherit hash;
+    };
+
+    patches = [
+      ./fix-rebar-config.patch
+      ./dedup-ebins.patch
+    ];
+
+    nativeBuildInputs = [
+      makeWrapper
+      erlang
+    ];
+
+    beamDeps = [ proper ];
+
+    makeFlags = [
+      "-e"
+      "MANDB=''"
+      "PREFIX=$$out"
+    ];
+
+    # override buildRebar3's install to let the builder use make install
+    installPhase = "";
+
+    doCheck = true;
+    checkTarget = "travis";
+
+    postFixup = ''
+      # LFE binaries are shell scripts which run erl and lfe.
+      # Add some stuff to PATH so the scripts can run without problems.
+      for f in $out/bin/*; do
+        wrapProgram $f \
+          --prefix PATH ":" "${
+            makeBinPath [
+              erlang
+              coreutils
+              bash
+            ]
+          }:$out/bin"
+        substituteInPlace $f --replace "/usr/bin/env" "${coreutils}/bin/env"
+      done
+    '';
+
+    meta = with lib; {
+      description = "Best of Erlang and of Lisp; at the same time";
+      longDescription = ''
+        LFE, Lisp Flavoured Erlang, is a lisp syntax front-end to the Erlang
+        compiler. Code produced with it is compatible with "normal" Erlang
+        code. An LFE evaluator and shell is also included.
+      '';
+
+      homepage = "https://lfe.io";
+      downloadPage = "https://github.com/lfe/lfe/releases";
+      changelog = "https://github.com/lfe/lfe/releases/tag/v${version}";
+
+      license = licenses.asl20;
+      teams = [ teams.beam ];
+      platforms = platforms.unix;
+    };
+  }
diff --git a/pkgs/development/interpreters/lfe/generic-builder.nix b/pkgs/development/interpreters/lfe/generic-builder.nix
deleted file mode 100644
index 46ce5daa801c..000000000000
--- a/pkgs/development/interpreters/lfe/generic-builder.nix
+++ /dev/null
@@ -1,133 +0,0 @@
-{
-  config,
-  lib,
-  fetchFromGitHub,
-  erlang,
-  makeWrapper,
-  coreutils,
-  bash,
-  buildRebar3,
-  buildHex,
-}:
-
-{
-  baseName ? "lfe",
-  version,
-  maximumOTPVersion,
-  sha256 ? "",
-  hash ? "",
-  rev ? version,
-  src ? fetchFromGitHub {
-    inherit hash rev sha256;
-    owner = "lfe";
-    repo = "lfe";
-  },
-  patches ? [ ],
-}:
-
-let
-  inherit (lib)
-    assertMsg
-    makeBinPath
-    optionalString
-    getVersion
-    versionAtLeast
-    versionOlder
-    versions
-    ;
-
-  mainVersion = versions.major (getVersion erlang);
-
-  maxAssert = versionAtLeast maximumOTPVersion mainVersion;
-
-  proper = buildHex {
-    name = "proper";
-    version = "1.4.0";
-
-    sha256 = "sha256-GChYQhhb0z772pfRNKXLWgiEOE2zYRn+4OPPpIhWjLs=";
-  };
-
-in
-if !config.allowAliases && !maxAssert then
-  # Don't throw without aliases to not break CI.
-  null
-else
-  assert assertMsg maxAssert ''
-    LFE ${version} is supported on OTP <=${maximumOTPVersion}, not ${mainVersion}.
-  '';
-  buildRebar3 {
-    name = baseName;
-
-    inherit src version;
-
-    nativeBuildInputs = [
-      makeWrapper
-      erlang
-    ];
-    beamDeps = [ proper ];
-    patches = [
-      ./fix-rebar-config.patch
-      ./dedup-ebins.patch
-    ]
-    ++ patches;
-    doCheck = true;
-    checkTarget = "travis";
-
-    makeFlags = [
-      "-e"
-      "MANDB=''"
-      "PREFIX=$$out"
-    ];
-
-    # These installPhase tricks are based on Elixir's Makefile.
-    # TODO: Make, upload, and apply a patch.
-    installPhase = optionalString (versionOlder version "1.3") ''
-      local libdir=$out/lib/lfe
-      local ebindir=$libdir/ebin
-      local bindir=$libdir/bin
-
-      rm -Rf $ebindir
-      install -m755 -d $ebindir
-      install -m644 _build/default/lib/lfe/ebin/* $ebindir
-
-      install -m755 -d $bindir
-
-      for bin in bin/lfe{,c,doc,script}; do install -m755 $bin $bindir; done
-
-      install -m755 -d $out/bin
-      for file in $bindir/*; do ln -sf $file $out/bin/; done
-    '';
-
-    # Thanks again, Elixir.
-    postFixup = ''
-      # LFE binaries are shell scripts which run erl and lfe.
-      # Add some stuff to PATH so the scripts can run without problems.
-      for f in $out/bin/*; do
-        wrapProgram $f \
-          --prefix PATH ":" "${
-            makeBinPath [
-              erlang
-              coreutils
-              bash
-            ]
-          }:$out/bin"
-        substituteInPlace $f --replace "/usr/bin/env" "${coreutils}/bin/env"
-      done
-    '';
-
-    meta = with lib; {
-      description = "Best of Erlang and of Lisp; at the same time";
-      longDescription = ''
-        LFE, Lisp Flavoured Erlang, is a lisp syntax front-end to the Erlang
-        compiler. Code produced with it is compatible with "normal" Erlang
-        code. An LFE evaluator and shell is also included.
-      '';
-
-      homepage = "https://lfe.io";
-      downloadPage = "https://github.com/rvirding/lfe/releases";
-
-      license = licenses.asl20;
-      teams = [ teams.beam ];
-      platforms = platforms.unix;
-    };
-  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed44f7e1808b..6be98d492acf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5755,7 +5755,6 @@ with pkgs;
     rebar3WithPlugins
     fetchHex
     lfe
-    lfe_2_1
     ;
 
   beamPackages = dontRecurseIntoAttrs beam27Packages;
diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index e61045c98bcd..73546d459eec 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -52,7 +52,6 @@ in
       elixir_1_14
       elixir-ls
       lfe
-      lfe_2_1
       ;
   };
 
