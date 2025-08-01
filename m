From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: move to by-name part 2
Date: Fri, 01 Aug 2025 12:42:57 +0000
Message-ID: <430106.patch.147d02e310b4@nixpkgs.nixlore.dev>
In-Reply-To: <430106@nixpkgs.nixlore.dev>
References: <430106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430106/commits/147d02e310b472fcf1c1498d7d6bebb1acdbd6e7
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/freemind/default.nix   |  76 ---
 .../science/logic/cvc5/default.nix            |  71 --
 pkgs/by-name/cv/cvc5/package.nix              |  71 ++
 pkgs/by-name/fr/freemind/package.nix          |  76 +++
 pkgs/by-name/ja/jazzy/Gemfile                 |   2 +
 pkgs/by-name/ja/jazzy/Gemfile.lock            | 136 ++++
 pkgs/by-name/ja/jazzy/gemset.nix              | 637 ++++++++++++++++++
 pkgs/by-name/ja/jazzy/package.nix             |  24 +
 pkgs/by-name/jd/jdepend/package.nix           |  59 ++
 pkgs/by-name/li/lief/package.nix              |  74 ++
 pkgs/by-name/ni/nix-pin/package.nix           |  76 +++
 pkgs/by-name/pm/pmd/package.nix               |  54 ++
 pkgs/by-name/ra/rake/Gemfile                  |   2 +
 pkgs/by-name/ra/rake/Gemfile.lock             |  13 +
 pkgs/by-name/ra/rake/gemset.nix               |  12 +
 pkgs/by-name/ra/rake/package.nix              |  25 +
 pkgs/by-name/ro/roapi-http/package.nix        |  56 ++
 pkgs/by-name/si/sickgear/package.nix          |  57 ++
 .../override-python-version-check.patch       |  16 +
 .../so/solanum/dont-create-logdir.patch       |  14 +
 pkgs/by-name/so/solanum/package.nix           |  91 +++
 pkgs/by-name/sq/sqlint/Gemfile                |   2 +
 pkgs/by-name/sq/sqlint/Gemfile.lock           |  17 +
 pkgs/by-name/sq/sqlint/gemset.nix             |  34 +
 pkgs/by-name/sq/sqlint/package.nix            |  26 +
 pkgs/by-name/t/t/Gemfile                      |   6 +
 pkgs/by-name/t/t/Gemfile.lock                 |  65 ++
 pkgs/by-name/t/t/gemset.nix                   | 285 ++++++++
 pkgs/by-name/t/t/package.nix                  |  26 +
 pkgs/by-name/to/torque/package.nix            |  99 +++
 pkgs/by-name/we/webcord-vencord/package.nix   |   4 +-
 pkgs/by-name/we/webcord/package.nix           |   4 +-
 pkgs/development/libraries/lief/default.nix   |  74 --
 .../tools/analysis/jdepend/default.nix        |  59 --
 .../tools/analysis/pmd/default.nix            |  54 --
 .../tools/build-managers/rake/Gemfile         |   2 -
 .../tools/build-managers/rake/Gemfile.lock    |  13 -
 .../tools/build-managers/rake/default.nix     |  25 -
 .../tools/build-managers/rake/gemset.nix      |  12 -
 pkgs/development/tools/jazzy/Gemfile          |   2 -
 pkgs/development/tools/jazzy/Gemfile.lock     | 136 ----
 pkgs/development/tools/jazzy/default.nix      |  24 -
 pkgs/development/tools/jazzy/gemset.nix       | 637 ------------------
 pkgs/development/tools/sqlint/Gemfile         |   2 -
 pkgs/development/tools/sqlint/Gemfile.lock    |  17 -
 pkgs/development/tools/sqlint/default.nix     |  26 -
 pkgs/development/tools/sqlint/gemset.nix      |  34 -
 pkgs/servers/computing/torque/default.nix     |  99 ---
 pkgs/servers/irc/solanum/default.nix          |  91 ---
 .../irc/solanum/dont-create-logdir.patch      |  14 -
 pkgs/servers/roapi/http.nix                   |  56 --
 .../override-python-version-check.patch       |  16 -
 pkgs/servers/sickbeard/sickgear.nix           |  57 --
 pkgs/tools/misc/t/Gemfile                     |   6 -
 pkgs/tools/misc/t/Gemfile.lock                |  65 --
 pkgs/tools/misc/t/default.nix                 |  26 -
 pkgs/tools/misc/t/gemset.nix                  | 285 --------
 .../package-management/nix-pin/default.nix    |  76 ---
 pkgs/top-level/all-packages.nix               |  39 --
 59 files changed, 2059 insertions(+), 2098 deletions(-)
 delete mode 100644 pkgs/applications/misc/freemind/default.nix
 delete mode 100644 pkgs/applications/science/logic/cvc5/default.nix
 create mode 100644 pkgs/by-name/cv/cvc5/package.nix
 create mode 100644 pkgs/by-name/fr/freemind/package.nix
 create mode 100644 pkgs/by-name/ja/jazzy/Gemfile
 create mode 100644 pkgs/by-name/ja/jazzy/Gemfile.lock
 create mode 100644 pkgs/by-name/ja/jazzy/gemset.nix
 create mode 100644 pkgs/by-name/ja/jazzy/package.nix
 create mode 100644 pkgs/by-name/jd/jdepend/package.nix
 create mode 100644 pkgs/by-name/li/lief/package.nix
 create mode 100644 pkgs/by-name/ni/nix-pin/package.nix
 create mode 100644 pkgs/by-name/pm/pmd/package.nix
 create mode 100644 pkgs/by-name/ra/rake/Gemfile
 create mode 100644 pkgs/by-name/ra/rake/Gemfile.lock
 create mode 100644 pkgs/by-name/ra/rake/gemset.nix
 create mode 100644 pkgs/by-name/ra/rake/package.nix
 create mode 100644 pkgs/by-name/ro/roapi-http/package.nix
 create mode 100644 pkgs/by-name/si/sickgear/package.nix
 create mode 100644 pkgs/by-name/si/sickgear/patches/override-python-version-check.patch
 create mode 100644 pkgs/by-name/so/solanum/dont-create-logdir.patch
 create mode 100644 pkgs/by-name/so/solanum/package.nix
 create mode 100644 pkgs/by-name/sq/sqlint/Gemfile
 create mode 100644 pkgs/by-name/sq/sqlint/Gemfile.lock
 create mode 100644 pkgs/by-name/sq/sqlint/gemset.nix
 create mode 100644 pkgs/by-name/sq/sqlint/package.nix
 create mode 100644 pkgs/by-name/t/t/Gemfile
 create mode 100644 pkgs/by-name/t/t/Gemfile.lock
 create mode 100644 pkgs/by-name/t/t/gemset.nix
 create mode 100644 pkgs/by-name/t/t/package.nix
 create mode 100644 pkgs/by-name/to/torque/package.nix
 delete mode 100644 pkgs/development/libraries/lief/default.nix
 delete mode 100644 pkgs/development/tools/analysis/jdepend/default.nix
 delete mode 100644 pkgs/development/tools/analysis/pmd/default.nix
 delete mode 100644 pkgs/development/tools/build-managers/rake/Gemfile
 delete mode 100644 pkgs/development/tools/build-managers/rake/Gemfile.lock
 delete mode 100644 pkgs/development/tools/build-managers/rake/default.nix
 delete mode 100644 pkgs/development/tools/build-managers/rake/gemset.nix
 delete mode 100644 pkgs/development/tools/jazzy/Gemfile
 delete mode 100644 pkgs/development/tools/jazzy/Gemfile.lock
 delete mode 100644 pkgs/development/tools/jazzy/default.nix
 delete mode 100644 pkgs/development/tools/jazzy/gemset.nix
 delete mode 100644 pkgs/development/tools/sqlint/Gemfile
 delete mode 100644 pkgs/development/tools/sqlint/Gemfile.lock
 delete mode 100644 pkgs/development/tools/sqlint/default.nix
 delete mode 100644 pkgs/development/tools/sqlint/gemset.nix
 delete mode 100644 pkgs/servers/computing/torque/default.nix
 delete mode 100644 pkgs/servers/irc/solanum/default.nix
 delete mode 100644 pkgs/servers/irc/solanum/dont-create-logdir.patch
 delete mode 100644 pkgs/servers/roapi/http.nix
 delete mode 100644 pkgs/servers/sickbeard/patches/override-python-version-check.patch
 delete mode 100644 pkgs/servers/sickbeard/sickgear.nix
 delete mode 100644 pkgs/tools/misc/t/Gemfile
 delete mode 100644 pkgs/tools/misc/t/Gemfile.lock
 delete mode 100644 pkgs/tools/misc/t/default.nix
 delete mode 100644 pkgs/tools/misc/t/gemset.nix
 delete mode 100644 pkgs/tools/package-management/nix-pin/default.nix

diff --git a/pkgs/applications/misc/freemind/default.nix b/pkgs/applications/misc/freemind/default.nix
deleted file mode 100644
index 5e5d205c8ae9..000000000000
--- a/pkgs/applications/misc/freemind/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ant,
-  jdk,
-  jre,
-  makeWrapper,
-  stripJavaArchivesHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "freemind";
-  version = "1.0.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/freemind/freemind-src-${finalAttrs.version}.tar.gz";
-    hash = "sha256-AYKFEmsn6uc5K4w7+1E/Jb1wuZB0QOXrggnyC0+9hhk=";
-  };
-
-  nativeBuildInputs = [
-    ant
-    jdk
-    makeWrapper
-    stripJavaArchivesHook
-  ];
-
-  postPatch = ''
-    # disable the <buildnumer> task because it would edit version.properties
-    # and add a "last edited" header to it, which is non-deterministic
-    sed -i  '/<buildnumber/d' build.xml
-
-    # replace dependency on `which`
-    substituteInPlace freemind.sh \
-        --replace-fail "which" "type -p"
-  '';
-
-  preConfigure = ''
-    chmod +x *.sh
-    patchShebangs *.sh
-  '';
-
-  # Workaround for javac encoding errors
-  # Note: not sure if this is still needed
-  env.JAVA_TOOL_OPTIONS = "-Dfile.encoding=UTF8";
-
-  buildPhase = ''
-    runHook preBuild
-    ant build
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    ant dist -Ddist=$out/share/freemind
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    makeWrapper $out/share/freemind/freemind.sh $out/bin/freemind \
-        --set JAVA_HOME ${jre}
-  '';
-
-  meta = {
-    description = "Mind-mapping software";
-    homepage = "https://freemind.sourceforge.net/wiki/index.php/Main_Page";
-    mainProgram = "freemind";
-    maintainers = with lib.maintainers; [ tomasajt ];
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-      binaryBytecode # source bundles dependencies as jars
-    ];
-  };
-})
diff --git a/pkgs/applications/science/logic/cvc5/default.nix b/pkgs/applications/science/logic/cvc5/default.nix
deleted file mode 100644
index 295c7891407d..000000000000
--- a/pkgs/applications/science/logic/cvc5/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  flex,
-  cadical,
-  symfpu,
-  gmp,
-  python3,
-  gtest,
-  boost,
-  jdk,
-  libpoly,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cvc5";
-  version = "1.3.0";
-
-  src = fetchFromGitHub {
-    owner = "cvc5";
-    repo = "cvc5";
-    rev = "cvc5-${version}";
-    hash = "sha256-w8rIGPG9BTEPV9HG2U40A4DYYnC6HaWbzqDKCRhaT00=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    flex
-  ];
-  buildInputs = [
-    cadical.dev
-    symfpu
-    gmp
-    gtest
-    boost
-    jdk
-    libpoly
-    (python3.withPackages (
-      ps: with ps; [
-        pyparsing
-        tomli
-      ]
-    ))
-  ];
-
-  preConfigure = ''
-    patchShebangs ./src/
-  '';
-
-  cmakeBuildType = "Production";
-
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=1"
-    "-DUSE_POLY=ON"
-  ];
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "High-performance theorem prover and SMT solver";
-    mainProgram = "cvc5";
-    homepage = "https://cvc5.github.io";
-    license = licenses.gpl3Only;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ shadaj ];
-  };
-}
diff --git a/pkgs/by-name/cv/cvc5/package.nix b/pkgs/by-name/cv/cvc5/package.nix
new file mode 100644
index 000000000000..295c7891407d
--- /dev/null
+++ b/pkgs/by-name/cv/cvc5/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  flex,
+  cadical,
+  symfpu,
+  gmp,
+  python3,
+  gtest,
+  boost,
+  jdk,
+  libpoly,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cvc5";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "cvc5";
+    repo = "cvc5";
+    rev = "cvc5-${version}";
+    hash = "sha256-w8rIGPG9BTEPV9HG2U40A4DYYnC6HaWbzqDKCRhaT00=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    flex
+  ];
+  buildInputs = [
+    cadical.dev
+    symfpu
+    gmp
+    gtest
+    boost
+    jdk
+    libpoly
+    (python3.withPackages (
+      ps: with ps; [
+        pyparsing
+        tomli
+      ]
+    ))
+  ];
+
+  preConfigure = ''
+    patchShebangs ./src/
+  '';
+
+  cmakeBuildType = "Production";
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=1"
+    "-DUSE_POLY=ON"
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "High-performance theorem prover and SMT solver";
+    mainProgram = "cvc5";
+    homepage = "https://cvc5.github.io";
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ shadaj ];
+  };
+}
diff --git a/pkgs/by-name/fr/freemind/package.nix b/pkgs/by-name/fr/freemind/package.nix
new file mode 100644
index 000000000000..f19484e10bfa
--- /dev/null
+++ b/pkgs/by-name/fr/freemind/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ant,
+  jdk8,
+  jre8,
+  makeWrapper,
+  stripJavaArchivesHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "freemind";
+  version = "1.0.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/freemind/freemind-src-${finalAttrs.version}.tar.gz";
+    hash = "sha256-AYKFEmsn6uc5K4w7+1E/Jb1wuZB0QOXrggnyC0+9hhk=";
+  };
+
+  nativeBuildInputs = [
+    ant
+    jdk8
+    makeWrapper
+    stripJavaArchivesHook
+  ];
+
+  postPatch = ''
+    # disable the <buildnumer> task because it would edit version.properties
+    # and add a "last edited" header to it, which is non-deterministic
+    sed -i  '/<buildnumber/d' build.xml
+
+    # replace dependency on `which`
+    substituteInPlace freemind.sh \
+        --replace-fail "which" "type -p"
+  '';
+
+  preConfigure = ''
+    chmod +x *.sh
+    patchShebangs *.sh
+  '';
+
+  # Workaround for javac encoding errors
+  # Note: not sure if this is still needed
+  env.JAVA_TOOL_OPTIONS = "-Dfile.encoding=UTF8";
+
+  buildPhase = ''
+    runHook preBuild
+    ant build
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    ant dist -Ddist=$out/share/freemind
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper $out/share/freemind/freemind.sh $out/bin/freemind \
+        --set JAVA_HOME ${jre8}
+  '';
+
+  meta = {
+    description = "Mind-mapping software";
+    homepage = "https://freemind.sourceforge.net/wiki/index.php/Main_Page";
+    mainProgram = "freemind";
+    maintainers = with lib.maintainers; [ tomasajt ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode # source bundles dependencies as jars
+    ];
+  };
+})
diff --git a/pkgs/by-name/ja/jazzy/Gemfile b/pkgs/by-name/ja/jazzy/Gemfile
new file mode 100644
index 000000000000..27c230a9829a
--- /dev/null
+++ b/pkgs/by-name/ja/jazzy/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'jazzy'
diff --git a/pkgs/by-name/ja/jazzy/Gemfile.lock b/pkgs/by-name/ja/jazzy/Gemfile.lock
new file mode 100644
index 000000000000..9a7af1a2f21b
--- /dev/null
+++ b/pkgs/by-name/ja/jazzy/Gemfile.lock
@@ -0,0 +1,136 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    CFPropertyList (3.0.7)
+      base64
+      nkf
+      rexml
+    activesupport (7.2.2.1)
+      base64
+      benchmark (>= 0.3)
+      bigdecimal
+      concurrent-ruby (~> 1.0, >= 1.3.1)
+      connection_pool (>= 2.2.5)
+      drb
+      i18n (>= 1.6, < 2)
+      logger (>= 1.4.2)
+      minitest (>= 5.1)
+      securerandom (>= 0.3)
+      tzinfo (~> 2.0, >= 2.0.5)
+    addressable (2.8.7)
+      public_suffix (>= 2.0.2, < 7.0)
+    algoliasearch (1.27.5)
+      httpclient (~> 2.8, >= 2.8.3)
+      json (>= 1.5.1)
+    atomos (0.1.3)
+    base64 (0.2.0)
+    benchmark (0.4.0)
+    bigdecimal (3.1.9)
+    claide (1.1.0)
+    cocoapods (1.16.2)
+      addressable (~> 2.8)
+      claide (>= 1.0.2, < 2.0)
+      cocoapods-core (= 1.16.2)
+      cocoapods-deintegrate (>= 1.0.3, < 2.0)
+      cocoapods-downloader (>= 2.1, < 3.0)
+      cocoapods-plugins (>= 1.0.0, < 2.0)
+      cocoapods-search (>= 1.0.0, < 2.0)
+      cocoapods-trunk (>= 1.6.0, < 2.0)
+      cocoapods-try (>= 1.1.0, < 2.0)
+      colored2 (~> 3.1)
+      escape (~> 0.0.4)
+      fourflusher (>= 2.3.0, < 3.0)
+      gh_inspector (~> 1.0)
+      molinillo (~> 0.8.0)
+      nap (~> 1.0)
+      ruby-macho (>= 2.3.0, < 3.0)
+      xcodeproj (>= 1.27.0, < 2.0)
+    cocoapods-core (1.16.2)
+      activesupport (>= 5.0, < 8)
+      addressable (~> 2.8)
+      algoliasearch (~> 1.0)
+      concurrent-ruby (~> 1.1)
+      fuzzy_match (~> 2.0.4)
+      nap (~> 1.0)
+      netrc (~> 0.11)
+      public_suffix (~> 4.0)
+      typhoeus (~> 1.0)
+    cocoapods-deintegrate (1.0.5)
+    cocoapods-downloader (2.1)
+    cocoapods-plugins (1.0.0)
+      nap
+    cocoapods-search (1.0.1)
+    cocoapods-trunk (1.6.0)
+      nap (>= 0.8, < 2.0)
+      netrc (~> 0.11)
+    cocoapods-try (1.2.0)
+    colored2 (3.1.2)
+    concurrent-ruby (1.3.5)
+    connection_pool (2.5.0)
+    drb (2.2.1)
+    escape (0.0.4)
+    ethon (0.16.0)
+      ffi (>= 1.15.0)
+    ffi (1.17.1)
+    fourflusher (2.3.1)
+    fuzzy_match (2.0.4)
+    gh_inspector (1.1.3)
+    httpclient (2.9.0)
+      mutex_m
+    i18n (1.14.7)
+      concurrent-ruby (~> 1.0)
+    jazzy (0.15.3)
+      cocoapods (~> 1.5)
+      mustache (~> 1.1)
+      open4 (~> 1.3)
+      redcarpet (~> 3.4)
+      rexml (>= 3.2.7, < 4.0)
+      rouge (>= 2.0.6, < 5.0)
+      sassc (~> 2.1)
+      sqlite3 (~> 1.3)
+      xcinvoke (~> 0.3.0)
+    json (2.10.2)
+    liferaft (0.0.6)
+    logger (1.6.6)
+    mini_portile2 (2.8.8)
+    minitest (5.25.5)
+    molinillo (0.8.0)
+    mustache (1.1.1)
+    mutex_m (0.3.0)
+    nanaimo (0.4.0)
+    nap (1.1.0)
+    netrc (0.11.0)
+    nkf (0.2.0)
+    open4 (1.3.4)
+    public_suffix (4.0.7)
+    redcarpet (3.6.1)
+    rexml (3.4.1)
+    rouge (4.5.1)
+    ruby-macho (2.5.1)
+    sassc (2.4.0)
+      ffi (~> 1.9)
+    securerandom (0.4.1)
+    sqlite3 (1.7.3)
+      mini_portile2 (~> 2.8.0)
+    typhoeus (1.4.1)
+      ethon (>= 0.9.0)
+    tzinfo (2.0.6)
+      concurrent-ruby (~> 1.0)
+    xcinvoke (0.3.0)
+      liferaft (~> 0.0.6)
+    xcodeproj (1.27.0)
+      CFPropertyList (>= 2.3.3, < 4.0)
+      atomos (~> 0.1.3)
+      claide (>= 1.0.2, < 2.0)
+      colored2 (~> 3.1)
+      nanaimo (~> 0.4.0)
+      rexml (>= 3.3.6, < 4.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  jazzy
+
+BUNDLED WITH
+   2.6.2
diff --git a/pkgs/by-name/ja/jazzy/gemset.nix b/pkgs/by-name/ja/jazzy/gemset.nix
new file mode 100644
index 000000000000..ca2158e579fe
--- /dev/null
+++ b/pkgs/by-name/ja/jazzy/gemset.nix
@@ -0,0 +1,637 @@
+{
+  activesupport = {
+    dependencies = [
+      "base64"
+      "benchmark"
+      "bigdecimal"
+      "concurrent-ruby"
+      "connection_pool"
+      "drb"
+      "i18n"
+      "logger"
+      "minitest"
+      "securerandom"
+      "tzinfo"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1xa7hr4gp2p86ly6n1j2skyx8pfg6yi621kmnh7zhxr9m7wcnaw4";
+      type = "gem";
+    };
+    version = "7.2.2.1";
+  };
+  addressable = {
+    dependencies = [ "public_suffix" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0cl2qpvwiffym62z991ynks7imsm87qmgxf0yfsmlwzkgi9qcaa6";
+      type = "gem";
+    };
+    version = "2.8.7";
+  };
+  algoliasearch = {
+    dependencies = [
+      "httpclient"
+      "json"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0ly8zsgvih540xmxr098hsngv61cf119wf28q5hbvi1f7kgwvh96";
+      type = "gem";
+    };
+    version = "1.27.5";
+  };
+  atomos = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "17vq6sjyswr5jfzwdccw748kgph6bdw30bakwnn6p8sl4hpv4hvx";
+      type = "gem";
+    };
+    version = "0.1.3";
+  };
+  base64 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "01qml0yilb9basf7is2614skjp8384h2pycfx86cr8023arfj98g";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
+  benchmark = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0jl71qcgamm96dzyqk695j24qszhcc7liw74qc83fpjljp2gh4hg";
+      type = "gem";
+    };
+    version = "0.4.0";
+  };
+  bigdecimal = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1k6qzammv9r6b2cw3siasaik18i6wjc5m0gw5nfdc6jj64h79z1g";
+      type = "gem";
+    };
+    version = "3.1.9";
+  };
+  CFPropertyList = {
+    dependencies = [
+      "base64"
+      "nkf"
+      "rexml"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0k1w5i4lb1z941m7ds858nly33f3iv12wvr1zav5x3fa99hj2my4";
+      type = "gem";
+    };
+    version = "3.0.7";
+  };
+  claide = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0bpqhc0kqjp1bh9b7ffc395l9gfls0337rrhmab4v46ykl45qg3d";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  cocoapods = {
+    dependencies = [
+      "addressable"
+      "claide"
+      "cocoapods-core"
+      "cocoapods-deintegrate"
+      "cocoapods-downloader"
+      "cocoapods-plugins"
+      "cocoapods-search"
+      "cocoapods-trunk"
+      "cocoapods-try"
+      "colored2"
+      "escape"
+      "fourflusher"
+      "gh_inspector"
+      "molinillo"
+      "nap"
+      "ruby-macho"
+      "xcodeproj"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0phyvpx78jlrpvldbxjmzq92mfx6l66va2fz2s5xpwrdydhciw8g";
+      type = "gem";
+    };
+    version = "1.16.2";
+  };
+  cocoapods-core = {
+    dependencies = [
+      "activesupport"
+      "addressable"
+      "algoliasearch"
+      "concurrent-ruby"
+      "fuzzy_match"
+      "nap"
+      "netrc"
+      "public_suffix"
+      "typhoeus"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0ay1dwjg79rfa6mbfyy96in0k364dgn7s8ps6v7n07k9432bbcab";
+      type = "gem";
+    };
+    version = "1.16.2";
+  };
+  cocoapods-deintegrate = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "18pnng0lv5z6kpp8hnki0agdxx979iq6hxkfkglsyqzmir22lz2i";
+      type = "gem";
+    };
+    version = "1.0.5";
+  };
+  cocoapods-downloader = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ldnwwsx44i2xsdmsmyz9xrar19lfy5s5xslvral1p3674dvwvmv";
+      type = "gem";
+    };
+    version = "2.1";
+  };
+  cocoapods-plugins = {
+    dependencies = [ "nap" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "16na82sfyc8801qs1n22nwq486s4j7yj6rj7fcp8cbxmj371fpbj";
+      type = "gem";
+    };
+    version = "1.0.0";
+  };
+  cocoapods-search = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "12amy0nknv09bvzix8bkmcjn996c50c4ms20v2dl7v8rcw73n4qv";
+      type = "gem";
+    };
+    version = "1.0.1";
+  };
+  cocoapods-trunk = {
+    dependencies = [
+      "nap"
+      "netrc"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0cgdx7z9psxxrsa13fk7qc9i6jskrwcafhrdz94avzia2y6dlnsz";
+      type = "gem";
+    };
+    version = "1.6.0";
+  };
+  cocoapods-try = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1znyp625rql37ivb5rk9fk9564cmax8icxfr041ysivpdrn98nql";
+      type = "gem";
+    };
+    version = "1.2.0";
+  };
+  colored2 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0jlbqa9q4mvrm73aw9mxh23ygzbjiqwisl32d8szfb5fxvbjng5i";
+      type = "gem";
+    };
+    version = "3.1.2";
+  };
+  concurrent-ruby = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ipbrgvf0pp6zxdk5ascp6i29aybz2bx9wdrlchjmpx6mhvkwfw1";
+      type = "gem";
+    };
+    version = "1.3.5";
+  };
+  connection_pool = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1z7bag6zb2vwi7wp2bkdkmk7swkj6zfnbsnc949qq0wfsgw94fr3";
+      type = "gem";
+    };
+    version = "2.5.0";
+  };
+  drb = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0h5kbj9hvg5hb3c7l425zpds0vb42phvln2knab8nmazg2zp5m79";
+      type = "gem";
+    };
+    version = "2.2.1";
+  };
+  escape = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0sa1xkfc9jvkwyw1jbz3jhkq0ms1zrvswi6mmfiwcisg5fp497z4";
+      type = "gem";
+    };
+    version = "0.0.4";
+  };
+  ethon = {
+    dependencies = [ "ffi" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "17ix0mijpsy3y0c6ywrk5ibarmvqzjsirjyprpsy3hwax8fdm85v";
+      type = "gem";
+    };
+    version = "0.16.0";
+  };
+  ffi = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0fgwn1grxf4zxmyqmb9i4z2hr111585n9jnk17y6y7hhs7dv1xi6";
+      type = "gem";
+    };
+    version = "1.17.1";
+  };
+  fourflusher = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1afabh3g3gwj0ad53fs62waks815xcckf7pkci76l6vrghffcg8v";
+      type = "gem";
+    };
+    version = "2.3.1";
+  };
+  fuzzy_match = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "19gw1ifsgfrv7xdi6n61658vffgm1867f4xdqfswb2b5h6alzpmm";
+      type = "gem";
+    };
+    version = "2.0.4";
+  };
+  gh_inspector = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0f8r9byajj3bi2c7c5sqrc7m0zrv3nblfcd4782lw5l73cbsgk04";
+      type = "gem";
+    };
+    version = "1.1.3";
+  };
+  httpclient = {
+    dependencies = [ "mutex_m" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1j4qwj1nv66v3n9s4xqf64x2galvjm630bwa5xngicllwic5jr2b";
+      type = "gem";
+    };
+    version = "2.9.0";
+  };
+  i18n = {
+    dependencies = [ "concurrent-ruby" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "03sx3ahz1v5kbqjwxj48msw3maplpp2iyzs22l4jrzrqh4zmgfnf";
+      type = "gem";
+    };
+    version = "1.14.7";
+  };
+  jazzy = {
+    dependencies = [
+      "cocoapods"
+      "mustache"
+      "open4"
+      "redcarpet"
+      "rexml"
+      "rouge"
+      "sassc"
+      "sqlite3"
+      "xcinvoke"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1rv6fy1g1iy4aaq421mxcfqwsry0ca5z3cs0ds8aklfrbw008mpm";
+      type = "gem";
+    };
+    version = "0.15.3";
+  };
+  json = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "01lbdaizhkxmrw4y8j3wpvsryvnvzmg0pfs56c52laq2jgdfmq1l";
+      type = "gem";
+    };
+    version = "2.10.2";
+  };
+  liferaft = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1kasbbx84gzsxx8w8bgr6xjg43h9bvzzaqg7si8jirnja8yc27k3";
+      type = "gem";
+    };
+    version = "0.0.6";
+  };
+  logger = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "05s008w9vy7is3njblmavrbdzyrwwc1fsziffdr58w9pwqj8sqfx";
+      type = "gem";
+    };
+    version = "1.6.6";
+  };
+  mini_portile2 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0x8asxl83msn815lwmb2d7q5p29p7drhjv5va0byhk60v9n16iwf";
+      type = "gem";
+    };
+    version = "2.8.8";
+  };
+  minitest = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0mn7q9yzrwinvfvkyjiz548a4rmcwbmz2fn9nyzh4j1snin6q6rr";
+      type = "gem";
+    };
+    version = "5.25.5";
+  };
+  molinillo = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0p846facmh1j5xmbrpgzadflspvk7bzs3sykrh5s7qi4cdqz5gzg";
+      type = "gem";
+    };
+    version = "0.8.0";
+  };
+  mustache = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1l0p4wx15mi3wnamfv92ipkia4nsx8qi132c6g51jfdma3fiz2ch";
+      type = "gem";
+    };
+    version = "1.1.1";
+  };
+  mutex_m = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0l875dw0lk7b2ywa54l0wjcggs94vb7gs8khfw9li75n2sn09jyg";
+      type = "gem";
+    };
+    version = "0.3.0";
+  };
+  nanaimo = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "08q73nchv8cpk28h1sdnf5z6a862fcf4mxy1d58z25xb3dankw7s";
+      type = "gem";
+    };
+    version = "0.4.0";
+  };
+  nap = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0xm5xssxk5s03wjarpipfm39qmgxsalb46v1prsis14x1xk935ll";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  netrc = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0gzfmcywp1da8nzfqsql2zqi648mfnx6qwkig3cv36n9m0yy676y";
+      type = "gem";
+    };
+    version = "0.11.0";
+  };
+  nkf = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "09piyp2pd74klb9wcn0zw4mb5l0k9wzwppxggxi1yi95l2ym3hgv";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
+  open4 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1cgls3f9dlrpil846q0w7h66vsc33jqn84nql4gcqkk221rh7px1";
+      type = "gem";
+    };
+    version = "1.3.4";
+  };
+  public_suffix = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1f3knlwfwm05sfbaihrxm4g772b79032q14c16q4b38z8bi63qcb";
+      type = "gem";
+    };
+    version = "4.0.7";
+  };
+  redcarpet = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0iglapqs4av4za9yfaac0lna7s16fq2xn36wpk380m55d8792i6l";
+      type = "gem";
+    };
+    version = "3.6.1";
+  };
+  rexml = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
+      type = "gem";
+    };
+    version = "3.4.1";
+  };
+  rouge = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1pchwrkr0994v7mh054lcp0na3bk3mj2sk0dc33bn6bhxrnirj1a";
+      type = "gem";
+    };
+    version = "4.5.1";
+  };
+  ruby-macho = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1jgmhj4srl7cck1ipbjys6q4klcs473gq90bm59baw4j1wpfaxch";
+      type = "gem";
+    };
+    version = "2.5.1";
+  };
+  sassc = {
+    dependencies = [ "ffi" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0gpqv48xhl8mb8qqhcifcp0pixn206a7imc07g48armklfqa4q2c";
+      type = "gem";
+    };
+    version = "2.4.0";
+  };
+  securerandom = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1cd0iriqfsf1z91qg271sm88xjnfd92b832z49p1nd542ka96lfc";
+      type = "gem";
+    };
+    version = "0.4.1";
+  };
+  sqlite3 = {
+    dependencies = [ "mini_portile2" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "073hd24qwx9j26cqbk0jma0kiajjv9fb8swv9rnz8j4mf0ygcxzs";
+      type = "gem";
+    };
+    version = "1.7.3";
+  };
+  typhoeus = {
+    dependencies = [ "ethon" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0z7gamf6s83wy0yqms3bi4srirn3fc0lc7n65lqanidxcj1xn5qw";
+      type = "gem";
+    };
+    version = "1.4.1";
+  };
+  tzinfo = {
+    dependencies = [ "concurrent-ruby" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "16w2g84dzaf3z13gxyzlzbf748kylk5bdgg3n1ipvkvvqy685bwd";
+      type = "gem";
+    };
+    version = "2.0.6";
+  };
+  xcinvoke = {
+    dependencies = [ "liferaft" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "16pyq7wvx2c0fywrqxk3vg6psa3yjhbd7hw7hv2mjim6myjkdsb7";
+      type = "gem";
+    };
+    version = "0.3.0";
+  };
+  xcodeproj = {
+    dependencies = [
+      "CFPropertyList"
+      "atomos"
+      "claide"
+      "colored2"
+      "nanaimo"
+      "rexml"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1lslz1kfb8jnd1ilgg02qx0p0y6yiq8wwk84mgg2ghh58lxsgiwc";
+      type = "gem";
+    };
+    version = "1.27.0";
+  };
+}
diff --git a/pkgs/by-name/ja/jazzy/package.nix b/pkgs/by-name/ja/jazzy/package.nix
new file mode 100644
index 000000000000..ef04d10d5c4a
--- /dev/null
+++ b/pkgs/by-name/ja/jazzy/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "jazzy";
+  gemdir = ./.;
+  exes = [ "jazzy" ];
+
+  passthru.updateScript = bundlerUpdateScript "jazzy";
+
+  meta = with lib; {
+    description = "Command-line utility that generates documentation for Swift or Objective-C";
+    homepage = "https://github.com/realm/jazzy";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [
+      peterromfeldhk
+      nicknovitski
+    ];
+  };
+}
diff --git a/pkgs/by-name/jd/jdepend/package.nix b/pkgs/by-name/jd/jdepend/package.nix
new file mode 100644
index 000000000000..135c7e0a7501
--- /dev/null
+++ b/pkgs/by-name/jd/jdepend/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ant,
+  jdk8,
+  makeWrapper,
+  stripJavaArchivesHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jdepend";
+  version = "2.10";
+
+  src = fetchFromGitHub {
+    owner = "clarkware";
+    repo = "jdepend";
+    rev = finalAttrs.version;
+    hash = "sha256-0/xGgAaJ7TTUHxShJbbcPzTODk4lDn+FOn5St5McrtM=";
+  };
+
+  nativeBuildInputs = [
+    ant
+    jdk8
+    makeWrapper
+    stripJavaArchivesHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    ant jar
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 dist/jdepend-*.jar -t $out/share/jdepend
+
+    makeWrapper ${jdk8.jre}/bin/java $out/bin/jdepend \
+        --add-flags "-classpath $out/share/jdepend/jdepend-*.jar"
+
+    for type in "swingui" "textui" "xmlui"; do
+      makeWrapper $out/bin/jdepend $out/bin/jdepend-$type \
+          --add-flags "jdepend.$type.JDepend"
+    done
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    changelog = "https://github.com/clarkware/jdepend/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    description = "Traverses Java class file directories and generates design quality metrics for each Java package";
+    homepage = "http://www.clarkware.com/software/JDepend.html";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ pSub ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/li/lief/package.nix b/pkgs/by-name/li/lief/package.nix
new file mode 100644
index 000000000000..c01e98410526
--- /dev/null
+++ b/pkgs/by-name/li/lief/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+  cmake,
+  ninja,
+}:
+
+let
+  pyEnv = python3.withPackages (ps: [
+    ps.setuptools
+    ps.tomli
+    ps.pip
+    ps.setuptools
+  ]);
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lief";
+  version = "0.16.6";
+
+  src = fetchFromGitHub {
+    owner = "lief-project";
+    repo = "LIEF";
+    tag = finalAttrs.version;
+    hash = "sha256-SvwFyhIBuG0u5rE7+1OaO7VZu4/X4jVI6oFOm5+yCd8=";
+  };
+
+  outputs = [
+    "out"
+    "py"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  # Not in propagatedBuildInputs because only the $py output needs it; $out is
+  # just the library itself (e.g. C/C++ headers).
+  buildInputs = with python3.pkgs; [
+    python
+    build
+    pathspec
+    pip
+    pydantic
+    scikit-build-core
+  ];
+
+  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic)) ];
+
+  postBuild = ''
+    pushd ../api/python
+    ${pyEnv.interpreter} -m build --no-isolation --wheel --skip-dependency-check --config-setting=--parallel=$NIX_BUILD_CORES
+    popd
+  '';
+
+  postInstall = ''
+    pushd ../api/python
+    ${pyEnv.interpreter} -m pip install --prefix $py dist/*.whl
+    popd
+  '';
+
+  meta = with lib; {
+    description = "Library to Instrument Executable Formats";
+    homepage = "https://lief.quarkslab.com/";
+    license = [ licenses.asl20 ];
+    platforms = with platforms; linux ++ darwin;
+    maintainers = with maintainers; [
+      lassulus
+      genericnerdyusername
+    ];
+  };
+})
diff --git a/pkgs/by-name/ni/nix-pin/package.nix b/pkgs/by-name/ni/nix-pin/package.nix
new file mode 100644
index 000000000000..b249652e9819
--- /dev/null
+++ b/pkgs/by-name/ni/nix-pin/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  pkgs,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+  nix,
+  git,
+  makeWrapper,
+  runtimeShell,
+}:
+let
+  self = stdenv.mkDerivation rec {
+    pname = "nix-pin";
+    version = "0.4.0";
+    src = fetchFromGitHub {
+      owner = "timbertson";
+      repo = "nix-pin";
+      rev = "version-${version}";
+      sha256 = "1pccvc0iqapms7kidrh09g5fdx44x622r5l9k7bkmssp3v4c68vy";
+    };
+    nativeBuildInputs = [ makeWrapper ];
+    buildInputs = [ python3 ];
+    installPhase = ''
+      mkdir "$out"
+      cp -r bin share "$out"
+      wrapProgram $out/bin/nix-pin \
+        --prefix PATH : "${
+          lib.makeBinPath [
+            nix
+            git
+          ]
+        }"
+    '';
+    passthru =
+      let
+        defaults = import "${self}/share/nix/defaults.nix";
+      in
+      {
+        api =
+          {
+            pinConfig ? defaults.pinConfig,
+          }:
+          let
+            impl = import "${self}/share/nix/api.nix" { inherit pkgs pinConfig; };
+          in
+          {
+            inherit (impl) augmentedPkgs pins callPackage;
+          };
+        updateScript = ''
+          #!${runtimeShell}
+          set -e
+          echo
+          cd ${toString ./.}
+          ${pkgs.nix-update-source}/bin/nix-update-source \
+            --prompt version \
+            --replace-attr version \
+            --set owner timbertson \
+            --set repo nix-pin \
+            --set type fetchFromGitHub \
+            --set rev 'version-{version}' \
+            --substitute rev 'version-''${{version}}' \
+            --modify-nix default.nix
+        '';
+      };
+    meta = with lib; {
+      homepage = "https://github.com/timbertson/nix-pin";
+      description = "nixpkgs development utility";
+      license = licenses.mit;
+      maintainers = [ maintainers.timbertson ];
+      platforms = platforms.all;
+      mainProgram = "nix-pin";
+    };
+  };
+in
+self
diff --git a/pkgs/by-name/pm/pmd/package.nix b/pkgs/by-name/pm/pmd/package.nix
new file mode 100644
index 000000000000..2be5fdf1012a
--- /dev/null
+++ b/pkgs/by-name/pm/pmd/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  makeWrapper,
+  jdk8,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pmd";
+  version = "6.55.0";
+
+  src = fetchurl {
+    url = "https://github.com/pmd/pmd/releases/download/pmd_releases/${version}/pmd-bin-${version}.zip";
+    hash = "sha256-Iaz5bUPLQNWRyszMHCCmb8eW6t32nqYYEllER7rHoR0=";
+  };
+
+  nativeBuildInputs = [
+    unzip
+    makeWrapper
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 bin/run.sh $out/libexec/pmd
+    install -Dm644 lib/*.jar -t $out/lib/pmd
+
+    wrapProgram $out/libexec/pmd \
+        --prefix PATH : ${jdk8.jre}/bin \
+        --set LIB_DIR $out/lib/pmd
+
+    for app in pmd cpd cpdgui designer bgastviewer designerold ast-dump; do
+        makeWrapper $out/libexec/pmd $out/bin/$app --argv0 $app --add-flags $app
+    done
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Extensible cross-language static code analyzer";
+    homepage = "https://pmd.github.io/";
+    changelog = "https://pmd.github.io/pmd-${version}/pmd_release_notes.html";
+    platforms = platforms.unix;
+    license = with licenses; [
+      bsdOriginal
+      asl20
+    ];
+  };
+}
diff --git a/pkgs/by-name/ra/rake/Gemfile b/pkgs/by-name/ra/rake/Gemfile
new file mode 100644
index 000000000000..bd1ff6faa65c
--- /dev/null
+++ b/pkgs/by-name/ra/rake/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'rake'
diff --git a/pkgs/by-name/ra/rake/Gemfile.lock b/pkgs/by-name/ra/rake/Gemfile.lock
new file mode 100644
index 000000000000..d553a75764ef
--- /dev/null
+++ b/pkgs/by-name/ra/rake/Gemfile.lock
@@ -0,0 +1,13 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    rake (13.2.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  rake
+
+BUNDLED WITH
+   2.5.6
diff --git a/pkgs/by-name/ra/rake/gemset.nix b/pkgs/by-name/ra/rake/gemset.nix
new file mode 100644
index 000000000000..0cf78683c486
--- /dev/null
+++ b/pkgs/by-name/ra/rake/gemset.nix
@@ -0,0 +1,12 @@
+{
+  rake = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "17850wcwkgi30p7yqh60960ypn7yibacjjha0av78zaxwvd3ijs6";
+      type = "gem";
+    };
+    version = "13.2.1";
+  };
+}
diff --git a/pkgs/by-name/ra/rake/package.nix b/pkgs/by-name/ra/rake/package.nix
new file mode 100644
index 000000000000..73dbe5bea416
--- /dev/null
+++ b/pkgs/by-name/ra/rake/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "rake";
+  gemdir = ./.;
+  exes = [ "rake" ];
+
+  passthru.updateScript = bundlerUpdateScript "rake";
+
+  meta = with lib; {
+    description = "Software task management and build automation tool";
+    homepage = "https://github.com/ruby/rake";
+    license = with licenses; mit;
+    maintainers = with maintainers; [
+      manveru
+      nicknovitski
+    ];
+    platforms = platforms.unix;
+    mainProgram = "rake";
+  };
+}
diff --git a/pkgs/by-name/ro/roapi-http/package.nix b/pkgs/by-name/ro/roapi-http/package.nix
new file mode 100644
index 000000000000..7ad954a2d343
--- /dev/null
+++ b/pkgs/by-name/ro/roapi-http/package.nix
@@ -0,0 +1,56 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+}:
+let
+  pname = "roapi-http";
+  version = "0.6.0";
+  target = lib.optionalString stdenv.hostPlatform.isDarwin "apple-darwin";
+in
+# TODO build from source, currently compilation fails on darwin on snmalloc with
+#  ./mem/../ds/../pal/pal_apple.h:277:64: error: use of undeclared identifier 'kCCSuccess'
+#            reinterpret_cast<void*>(&result), sizeof(result)) != kCCSuccess)
+#
+# rustPlatform.buildRustPackage {
+#   pname = "roapi-http";
+#   inherit version;
+
+#   src = fetchFromGitHub {
+#     owner = "roapi";
+#     repo = "roapi";
+#     rev = "roapi-http-v${version}";
+#     sha256 = "sha256-qHAO3h+TTCQQ7vdd4CoXVGfKZ1fIxTWKqbUNnRsJaok=";
+#   };
+
+#   cargoHash = "sha256-qDJKC6MXeKerPFwJsNND3WkziFtGkTvCgVEsdPbBGAo=";
+
+#   buildAndTestSubdir = "roapi-http";
+
+#   nativeBuildInputs = [ cmake ];
+
+stdenv.mkDerivation rec {
+  inherit pname version;
+
+  src = fetchurl {
+    url = "https://github.com/roapi/roapi/releases/download/${pname}-v${version}/${pname}-${target}.tar.gz";
+    sha256 = "sha256-lv6BHg/LkrOlyq8D1udAYW8/AbZRb344YCcVnwo3ZHk=";
+  };
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    tar xvzf $src
+    mkdir -p "$out/bin"
+    cp roapi-http $out/bin
+  '';
+
+  meta = with lib; {
+    description = "Create full-fledged APIs for static datasets without writing a single line of code";
+    homepage = "https://roapi.github.io/docs/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ happysalada ];
+    platforms = platforms.darwin;
+  };
+}
diff --git a/pkgs/by-name/si/sickgear/package.nix b/pkgs/by-name/si/sickgear/package.nix
new file mode 100644
index 000000000000..2589b6f97c28
--- /dev/null
+++ b/pkgs/by-name/si/sickgear/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+  makeWrapper,
+  libarchive,
+}:
+
+let
+  pythonEnv = python3.withPackages (
+    ps: with ps; [
+      cheetah3
+      lxml
+    ]
+  );
+in
+stdenv.mkDerivation rec {
+  pname = "sickgear";
+  version = "3.33.2";
+
+  src = fetchFromGitHub {
+    owner = "SickGear";
+    repo = "SickGear";
+    rev = "release_${version}";
+    hash = "sha256-8cynBaVbFDI1hNwP03crkOf8Av+NCWr0xJLsZJpHLGs=";
+  };
+
+  patches = [
+    ./patches/override-python-version-check.patch
+  ];
+
+  dontBuild = true;
+  doCheck = false;
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    pythonEnv
+    libarchive
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/opt/sickgear
+    cp -R {autoProcessTV,gui,lib,sickgear,sickgear.py} $out/opt/sickgear/
+
+    makeWrapper $out/opt/sickgear/sickgear.py $out/bin/sickgear \
+      --suffix PATH : ${lib.makeBinPath [ libarchive ]}
+  '';
+
+  meta = with lib; {
+    description = "Most reliable stable TV fork of the great Sick-Beard to fully automate TV enjoyment with innovation";
+    mainProgram = "sickgear";
+    license = licenses.gpl3;
+    homepage = "https://github.com/SickGear/SickGear";
+    maintainers = with lib.maintainers; [ rembo10 ];
+  };
+}
diff --git a/pkgs/by-name/si/sickgear/patches/override-python-version-check.patch b/pkgs/by-name/si/sickgear/patches/override-python-version-check.patch
new file mode 100644
index 000000000000..983058660498
--- /dev/null
+++ b/pkgs/by-name/si/sickgear/patches/override-python-version-check.patch
@@ -0,0 +1,16 @@
+diff --git a/sickgear.py b/sickgear.py
+index c37e2b01..d69704a3 100755
+--- a/sickgear.py
++++ b/sickgear.py
+@@ -41,10 +41,7 @@ versions = [((3, 8, 0), (3, 8, 16)),
+             ((3, 10, 0), (3, 11, 3))]  # inclusive version ranges
+ if not any(list(map(lambda v: v[0] <= sys.version_info[:3] <= v[1], versions))) and not int(os.environ.get('PYT', 0)):
+     major, minor, micro = sys.version_info[:3]
+-    print('Python %s.%s.%s detected.' % (major, minor, micro))
+-    print('Sorry, SickGear requires a Python version %s' % ', '.join(map(
+-        lambda r: '%s - %s' % tuple(map(lambda v: str(v).replace(',', '.')[1:-1], r)), versions)))
+-    sys.exit(1)
++    pass
+ 
+ sys.path.insert(1, os.path.abspath(os.path.join(os.path.dirname(__file__), 'lib')))
+ is_win = 'win' == sys.platform[0:3]
diff --git a/pkgs/by-name/so/solanum/dont-create-logdir.patch b/pkgs/by-name/so/solanum/dont-create-logdir.patch
new file mode 100644
index 000000000000..e348dd7b85ba
--- /dev/null
+++ b/pkgs/by-name/so/solanum/dont-create-logdir.patch
@@ -0,0 +1,14 @@
+diff --git a/Makefile.am b/Makefile.am
+index 19e7b396..21093521 100644
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -35,9 +35,6 @@ include/serno.h:
+ 		echo '#define DATECODE 0UL' >>include/serno.h; \
+ 	fi
+ 
+-install-data-hook:
+-	test -d ${DESTDIR}${logdir} || mkdir -p ${DESTDIR}${logdir}
+-
+ install-exec-hook:
+ 	rm -f ${DESTDIR}${libdir}/*.la
+ 	rm -f ${DESTDIR}${moduledir}/*.la
diff --git a/pkgs/by-name/so/solanum/package.nix b/pkgs/by-name/so/solanum/package.nix
new file mode 100644
index 000000000000..796809cf5173
--- /dev/null
+++ b/pkgs/by-name/so/solanum/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  autoconf,
+  automake,
+  libtool,
+  bison,
+  fetchFromGitHub,
+  flex,
+  lksctp-tools,
+  openssl,
+  pkg-config,
+  sqlite,
+  util-linux,
+  unstableGitUpdater,
+  nixosTests,
+}:
+
+stdenv.mkDerivation {
+  pname = "solanum";
+  version = "0-unstable-2025-07-20";
+
+  src = fetchFromGitHub {
+    owner = "solanum-ircd";
+    repo = "solanum";
+    rev = "7feda92636c9d5b5e7decceee1273dd18b6cc31b";
+    hash = "sha256-cfDwdE2CA69dSg59Sn1TKk3OWxvoTIm/KCiKfgzokVU=";
+  };
+
+  patches = [
+    ./dont-create-logdir.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace include/defaults.h --replace 'ETCPATH "' '"/etc/solanum'
+  '';
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  configureFlags = [
+    "--enable-epoll"
+    "--enable-ipv6"
+    "--enable-openssl=${openssl.dev}"
+    "--with-program-prefix=solanum-"
+    "--localstatedir=/var/lib"
+    "--with-rundir=/run"
+    "--with-logdir=/var/log"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux) [
+    "--enable-sctp=${lksctp-tools.out}/lib"
+  ];
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    bison
+    flex
+    pkg-config
+    util-linux
+  ];
+
+  buildInputs = [
+    openssl
+    sqlite
+  ];
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  enableParallelBuilding = true;
+  # Missing install depends:
+  #   ...-binutils-2.40/bin/ld: cannot find ./.libs/libircd.so: No such file or directory
+  #   collect2: error: ld returned 1 exit status
+  #   make[4]: *** [Makefile:634: solanum] Error 1
+  enableParallelInstalling = false;
+
+  passthru = {
+    tests = { inherit (nixosTests) solanum; };
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = with lib; {
+    description = "IRCd for unified networks";
+    homepage = "https://github.com/solanum-ircd/solanum";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ hexa ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/sq/sqlint/Gemfile b/pkgs/by-name/sq/sqlint/Gemfile
new file mode 100644
index 000000000000..7f045baeaa01
--- /dev/null
+++ b/pkgs/by-name/sq/sqlint/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'sqlint'
diff --git a/pkgs/by-name/sq/sqlint/Gemfile.lock b/pkgs/by-name/sq/sqlint/Gemfile.lock
new file mode 100644
index 000000000000..9359528117d1
--- /dev/null
+++ b/pkgs/by-name/sq/sqlint/Gemfile.lock
@@ -0,0 +1,17 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    google-protobuf (3.25.5)
+    pg_query (4.2.3)
+      google-protobuf (>= 3.22.3)
+    sqlint (0.3.0)
+      pg_query (>= 1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  sqlint
+
+BUNDLED WITH
+   2.4.20
diff --git a/pkgs/by-name/sq/sqlint/gemset.nix b/pkgs/by-name/sq/sqlint/gemset.nix
new file mode 100644
index 000000000000..dd8ce2f48e5c
--- /dev/null
+++ b/pkgs/by-name/sq/sqlint/gemset.nix
@@ -0,0 +1,34 @@
+{
+  google-protobuf = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0fanhdf3vzghma51w1hqpp8s585mwzxgqkwvxj5is4q9j0pgwcs3";
+      type = "gem";
+    };
+    version = "3.25.5";
+  };
+  pg_query = {
+    dependencies = [ "google-protobuf" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "15ynrzqsmmbmxib8ri8n9k6z3l6rwd91j7y1mghm33nfgdf9bj8w";
+      type = "gem";
+    };
+    version = "4.2.3";
+  };
+  sqlint = {
+    dependencies = [ "pg_query" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "06gljzjhbfvxs85699jr1p7y2j8hhi629kfarad7yjqy7ssl541n";
+      type = "gem";
+    };
+    version = "0.3.0";
+  };
+}
diff --git a/pkgs/by-name/sq/sqlint/package.nix b/pkgs/by-name/sq/sqlint/package.nix
new file mode 100644
index 000000000000..a78c35ac1ecb
--- /dev/null
+++ b/pkgs/by-name/sq/sqlint/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "sqlint";
+  gemdir = ./.;
+
+  exes = [ "sqlint" ];
+
+  passthru.updateScript = bundlerUpdateScript "sqlint";
+
+  meta = with lib; {
+    description = "Simple SQL linter";
+    homepage = "https://github.com/purcell/sqlint";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      ariutta
+      nicknovitski
+      purcell
+    ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/t/t/Gemfile b/pkgs/by-name/t/t/Gemfile
new file mode 100644
index 000000000000..29813d30ba6b
--- /dev/null
+++ b/pkgs/by-name/t/t/Gemfile
@@ -0,0 +1,6 @@
+source "https://rubygems.org"
+
+gem 't'
+# Needed because the twitter gem changed API.
+# https://github.com/sferik/t/issues/402
+gem 'twitter', '~> 6.1.0'
diff --git a/pkgs/by-name/t/t/Gemfile.lock b/pkgs/by-name/t/t/Gemfile.lock
new file mode 100644
index 000000000000..9555e08f9715
--- /dev/null
+++ b/pkgs/by-name/t/t/Gemfile.lock
@@ -0,0 +1,65 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    addressable (2.6.0)
+      public_suffix (>= 2.0.2, < 4.0)
+    buftok (0.2.0)
+    domain_name (0.5.20180417)
+      unf (>= 0.0.5, < 1.0.0)
+    equalizer (0.0.11)
+    faraday (0.11.0)
+      multipart-post (>= 1.2, < 3)
+    geokit (1.13.1)
+    htmlentities (4.3.4)
+    http (2.2.2)
+      addressable (~> 2.3)
+      http-cookie (~> 1.0)
+      http-form_data (~> 1.0.1)
+      http_parser.rb (~> 0.6.0)
+    http-cookie (1.0.3)
+      domain_name (~> 0.5)
+    http-form_data (1.0.3)
+    http_parser.rb (0.6.0)
+    launchy (2.4.3)
+      addressable (~> 2.3)
+    memoizable (0.4.2)
+      thread_safe (~> 0.3, >= 0.3.1)
+    multipart-post (2.0.0)
+    naught (1.1.0)
+    oauth (0.5.4)
+    public_suffix (3.0.3)
+    retryable (2.0.4)
+    simple_oauth (0.3.1)
+    t (3.1.0)
+      geokit (~> 1.9)
+      htmlentities (~> 4.3)
+      launchy (~> 2.4)
+      oauth (~> 0.5.1)
+      retryable (~> 2.0)
+      thor (>= 0.19.1, < 2)
+      twitter (~> 6.0)
+    thor (0.20.3)
+    thread_safe (0.3.6)
+    twitter (6.1.0)
+      addressable (~> 2.5)
+      buftok (~> 0.2.0)
+      equalizer (= 0.0.11)
+      faraday (~> 0.11.0)
+      http (~> 2.1)
+      http_parser.rb (~> 0.6.0)
+      memoizable (~> 0.4.2)
+      naught (~> 1.1)
+      simple_oauth (~> 0.3.1)
+    unf (0.1.4)
+      unf_ext
+    unf_ext (0.0.7.6)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  t
+  twitter (~> 6.1.0)
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/by-name/t/t/gemset.nix b/pkgs/by-name/t/t/gemset.nix
new file mode 100644
index 000000000000..a742b7b1accd
--- /dev/null
+++ b/pkgs/by-name/t/t/gemset.nix
@@ -0,0 +1,285 @@
+{
+  addressable = {
+    dependencies = [ "public_suffix" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0bcm2hchn897xjhqj9zzsxf3n9xhddymj4lsclz508f4vw3av46l";
+      type = "gem";
+    };
+    version = "2.6.0";
+  };
+  buftok = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1rzsy1vy50v55x9z0nivf23y0r9jkmq6i130xa75pq9i8qrn1mxs";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
+  domain_name = {
+    dependencies = [ "unf" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0abdlwb64ns7ssmiqhdwgl27ly40x2l27l8hs8hn0z4kb3zd2x3v";
+      type = "gem";
+    };
+    version = "0.5.20180417";
+  };
+  equalizer = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1kjmx3fygx8njxfrwcmn7clfhjhb6bvv3scy2lyyi0wqyi3brra4";
+      type = "gem";
+    };
+    version = "0.0.11";
+  };
+  faraday = {
+    dependencies = [ "multipart-post" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "18p1csdivgwmshfw3mb698a3bn0yrykg30khk5qxjf6n168g91jr";
+      type = "gem";
+    };
+    version = "0.11.0";
+  };
+  geokit = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0mvdpbx88wflqqrcrfa54a5sckvj2sqzm304p7ji3c06frbhmxw8";
+      type = "gem";
+    };
+    version = "1.13.1";
+  };
+  htmlentities = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1nkklqsn8ir8wizzlakncfv42i32wc0w9hxp00hvdlgjr7376nhj";
+      type = "gem";
+    };
+    version = "4.3.4";
+  };
+  http = {
+    dependencies = [
+      "addressable"
+      "http-cookie"
+      "http-form_data"
+      "http_parser.rb"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1kcd9qp8vm1rkyp7gfh8j0dbl3zpi97vz2vbhpbcsdsa7l21a59r";
+      type = "gem";
+    };
+    version = "2.2.2";
+  };
+  http-cookie = {
+    dependencies = [ "domain_name" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "004cgs4xg5n6byjs7qld0xhsjq3n6ydfh897myr2mibvh6fjc49g";
+      type = "gem";
+    };
+    version = "1.0.3";
+  };
+  http-form_data = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0j8dwwbfpf8kc0lcsqcgy29lflszd1x4d7kc0f7227892m7r6y0m";
+      type = "gem";
+    };
+    version = "1.0.3";
+  };
+  "http_parser.rb" = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "15nidriy0v5yqfjsgsra51wmknxci2n2grliz78sf9pga3n0l7gi";
+      type = "gem";
+    };
+    version = "0.6.0";
+  };
+  launchy = {
+    dependencies = [ "addressable" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "190lfbiy1vwxhbgn4nl4dcbzxvm049jwc158r2x7kq3g5khjrxa2";
+      type = "gem";
+    };
+    version = "2.4.3";
+  };
+  memoizable = {
+    dependencies = [ "thread_safe" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0v42bvghsvfpzybfazl14qhkrjvx0xlmxz0wwqc960ga1wld5x5c";
+      type = "gem";
+    };
+    version = "0.4.2";
+  };
+  multipart-post = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "09k0b3cybqilk1gwrwwain95rdypixb2q9w65gd44gfzsd84xi1x";
+      type = "gem";
+    };
+    version = "2.0.0";
+  };
+  naught = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1wwjx35zgbc0nplp8a866iafk4zsrbhwwz4pav5gydr2wm26nksg";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  oauth = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1zszdg8q1b135z7l7crjj234k4j0m347hywp5kj6zsq7q78pw09y";
+      type = "gem";
+    };
+    version = "0.5.4";
+  };
+  public_suffix = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "08q64b5br692dd3v0a9wq9q5dvycc6kmiqmjbdxkxbfizggsvx6l";
+      type = "gem";
+    };
+    version = "3.0.3";
+  };
+  retryable = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1pxv5xgr08s9gv5npj7h3raxibywznrv2wcrb85ibhlhzgzcxggf";
+      type = "gem";
+    };
+    version = "2.0.4";
+  };
+  simple_oauth = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0dw9ii6m7wckml100xhjc6vxpjcry174lbi9jz5v7ibjr3i94y8l";
+      type = "gem";
+    };
+    version = "0.3.1";
+  };
+  t = {
+    dependencies = [
+      "geokit"
+      "htmlentities"
+      "launchy"
+      "oauth"
+      "retryable"
+      "thor"
+      "twitter"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0qj5zqc819yiscqbyb93alxillyli5ajvrr4gzq52clgkvyap7bd";
+      type = "gem";
+    };
+    version = "3.1.0";
+  };
+  thor = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1yhrnp9x8qcy5vc7g438amd5j9sw83ih7c30dr6g6slgw9zj3g29";
+      type = "gem";
+    };
+    version = "0.20.3";
+  };
+  thread_safe = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0nmhcgq6cgz44srylra07bmaw99f5271l0dpsvl5f75m44l0gmwy";
+      type = "gem";
+    };
+    version = "0.3.6";
+  };
+  twitter = {
+    dependencies = [
+      "addressable"
+      "buftok"
+      "equalizer"
+      "faraday"
+      "http"
+      "http_parser.rb"
+      "memoizable"
+      "naught"
+      "simple_oauth"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1l9zv0pg0q4mgcxyhzk2fj57bcs907mbargdr9l0ccnp6xi5sp8v";
+      type = "gem";
+    };
+    version = "6.1.0";
+  };
+  unf = {
+    dependencies = [ "unf_ext" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0bh2cf73i2ffh4fcpdn9ir4mhq8zi50ik0zqa1braahzadx536a9";
+      type = "gem";
+    };
+    version = "0.1.4";
+  };
+  unf_ext = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ll6w64ibh81qwvjx19h8nj7mngxgffg7aigjx11klvf5k2g4nxf";
+      type = "gem";
+    };
+    version = "0.0.7.6";
+  };
+}
diff --git a/pkgs/by-name/t/t/package.nix b/pkgs/by-name/t/t/package.nix
new file mode 100644
index 000000000000..2662a072b7ec
--- /dev/null
+++ b/pkgs/by-name/t/t/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "t";
+  gemdir = ./.;
+  exes = [ "t" ];
+
+  passthru.updateScript = bundlerUpdateScript "t";
+
+  meta = with lib; {
+    description = "Command-line power tool for Twitter";
+    homepage = "http://sferik.github.io/t/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      offline
+      manveru
+      nicknovitski
+    ];
+    platforms = platforms.unix;
+    mainProgram = "t";
+  };
+}
diff --git a/pkgs/by-name/to/torque/package.nix b/pkgs/by-name/to/torque/package.nix
new file mode 100644
index 000000000000..49210ab7179a
--- /dev/null
+++ b/pkgs/by-name/to/torque/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  autoreconfHook,
+  pkg-config,
+  flex,
+  bison,
+
+  openssl,
+  groff,
+  libxml2,
+  util-linux,
+  libtool,
+  which,
+  coreutils,
+  boost,
+  zlib,
+}:
+
+stdenv.mkDerivation {
+  pname = "torque";
+  version = "6.1.3h2";
+
+  src = fetchFromGitHub {
+    owner = "adaptivecomputing";
+    repo = "torque";
+    # branch 6.1.3h2, as they aren't pushing tags
+    # https://github.com/adaptivecomputing/torque/issues/467
+    rev = "458883319157cfc5c509046d09f9eb8e68e8d398";
+    sha256 = "1b56bc5j9wg87kcywzmhf7234byyrwax9v1pqsr9xmv2x7saakrr";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    flex
+    bison
+    libxml2
+  ];
+
+  buildInputs = [
+    openssl
+    groff
+    libxml2
+    util-linux
+    libtool
+    which
+    boost
+    zlib
+  ];
+
+  enableParallelBuilding = true;
+
+  # added to fix build with gcc7
+  env.NIX_CFLAGS_COMPILE = "-Wno-error -fpermissive";
+
+  postPatch = ''
+    substituteInPlace Makefile.am \
+      --replace-fail "contrib/init.d contrib/systemd" ""
+    substituteInPlace src/cmds/Makefile.am \
+      --replace-fail "/etc/" "$out/etc/"
+    substituteInPlace src/mom_rcp/pathnames.h \
+      --replace-fail /bin/cp ${coreutils}/bin/cp
+    substituteInPlace src/resmom/requests.c \
+      --replace-fail /bin/cp ${coreutils}/bin/cp
+  '';
+
+  preConfigure = ''
+    # fix broken libxml2 detection
+    sed -i '/xmlLib\=/c\xmlLib=xml2' ./configure
+
+    for s in fifo cray_t3e dec_cluster msic_cluster sgi_origin umn_cluster; do
+      substituteInPlace src/scheduler.cc/samples/$s/Makefile.in \
+        --replace-fail "schedprivdir = " "schedprivdir = $out/"
+    done
+
+    for f in $(find ./ -name Makefile.in); do
+      echo patching $f...
+      sed -i $f -e '/PBS_MKDIRS/d' -e '/chmod u+s/d'
+    done
+
+    patchShebangs buildutils
+  '';
+
+  postInstall = ''
+    install -Dm755 torque.setup buildutils/pbs_mkdirs -t $out/bin/
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/adaptivecomputing/torque";
+    description = "Resource management system for submitting and controlling jobs on supercomputers, clusters, and grids";
+    platforms = platforms.linux;
+    license = "TORQUEv1.1";
+  };
+}
diff --git a/pkgs/by-name/we/webcord-vencord/package.nix b/pkgs/by-name/we/webcord-vencord/package.nix
index de047eb43990..ceb69cc66988 100644
--- a/pkgs/by-name/we/webcord-vencord/package.nix
+++ b/pkgs/by-name/we/webcord-vencord/package.nix
@@ -1,6 +1,6 @@
 {
   # allow overriding electron
-  electron,
+  electron_36,
   webcord,
   replaceVars,
   lib,
@@ -8,7 +8,7 @@
 }:
 
 # nixpkgs-update: no auto update
-(webcord.override { inherit electron; }).overrideAttrs (old: {
+(webcord.override { inherit electron_36; }).overrideAttrs (old: {
   pname = "webcord-vencord";
 
   patches = (old.patches or [ ]) ++ [
diff --git a/pkgs/by-name/we/webcord/package.nix b/pkgs/by-name/we/webcord/package.nix
index 244def175a97..ae2a230af021 100644
--- a/pkgs/by-name/we/webcord/package.nix
+++ b/pkgs/by-name/we/webcord/package.nix
@@ -5,7 +5,7 @@
   copyDesktopItems,
   python3,
   xdg-utils,
-  electron,
+  electron_36,
   makeDesktopItem,
 }:
 
@@ -55,7 +55,7 @@ buildNpmPackage rec {
       install -Dm644 sources/assets/icons/app.png $out/share/icons/hicolor/256x256/apps/webcord.png
 
       # Add xdg-utils to path via suffix, per PR #181171
-      makeWrapper '${lib.getExe electron}' $out/bin/webcord \
+      makeWrapper '${lib.getExe electron_36}' $out/bin/webcord \
         --suffix PATH : "${binPath}" \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
         --add-flags $out/lib/node_modules/webcord/
diff --git a/pkgs/development/libraries/lief/default.nix b/pkgs/development/libraries/lief/default.nix
deleted file mode 100644
index c01e98410526..000000000000
--- a/pkgs/development/libraries/lief/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python3,
-  cmake,
-  ninja,
-}:
-
-let
-  pyEnv = python3.withPackages (ps: [
-    ps.setuptools
-    ps.tomli
-    ps.pip
-    ps.setuptools
-  ]);
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lief";
-  version = "0.16.6";
-
-  src = fetchFromGitHub {
-    owner = "lief-project";
-    repo = "LIEF";
-    tag = finalAttrs.version;
-    hash = "sha256-SvwFyhIBuG0u5rE7+1OaO7VZu4/X4jVI6oFOm5+yCd8=";
-  };
-
-  outputs = [
-    "out"
-    "py"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  # Not in propagatedBuildInputs because only the $py output needs it; $out is
-  # just the library itself (e.g. C/C++ headers).
-  buildInputs = with python3.pkgs; [
-    python
-    build
-    pathspec
-    pip
-    pydantic
-    scikit-build-core
-  ];
-
-  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic)) ];
-
-  postBuild = ''
-    pushd ../api/python
-    ${pyEnv.interpreter} -m build --no-isolation --wheel --skip-dependency-check --config-setting=--parallel=$NIX_BUILD_CORES
-    popd
-  '';
-
-  postInstall = ''
-    pushd ../api/python
-    ${pyEnv.interpreter} -m pip install --prefix $py dist/*.whl
-    popd
-  '';
-
-  meta = with lib; {
-    description = "Library to Instrument Executable Formats";
-    homepage = "https://lief.quarkslab.com/";
-    license = [ licenses.asl20 ];
-    platforms = with platforms; linux ++ darwin;
-    maintainers = with maintainers; [
-      lassulus
-      genericnerdyusername
-    ];
-  };
-})
diff --git a/pkgs/development/tools/analysis/jdepend/default.nix b/pkgs/development/tools/analysis/jdepend/default.nix
deleted file mode 100644
index 6ba10c6611c7..000000000000
--- a/pkgs/development/tools/analysis/jdepend/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  ant,
-  jdk,
-  makeWrapper,
-  stripJavaArchivesHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "jdepend";
-  version = "2.10";
-
-  src = fetchFromGitHub {
-    owner = "clarkware";
-    repo = "jdepend";
-    rev = finalAttrs.version;
-    hash = "sha256-0/xGgAaJ7TTUHxShJbbcPzTODk4lDn+FOn5St5McrtM=";
-  };
-
-  nativeBuildInputs = [
-    ant
-    jdk
-    makeWrapper
-    stripJavaArchivesHook
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    ant jar
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 dist/jdepend-*.jar -t $out/share/jdepend
-
-    makeWrapper ${jdk.jre}/bin/java $out/bin/jdepend \
-        --add-flags "-classpath $out/share/jdepend/jdepend-*.jar"
-
-    for type in "swingui" "textui" "xmlui"; do
-      makeWrapper $out/bin/jdepend $out/bin/jdepend-$type \
-          --add-flags "jdepend.$type.JDepend"
-    done
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    changelog = "https://github.com/clarkware/jdepend/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    description = "Traverses Java class file directories and generates design quality metrics for each Java package";
-    homepage = "http://www.clarkware.com/software/JDepend.html";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ pSub ];
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/development/tools/analysis/pmd/default.nix b/pkgs/development/tools/analysis/pmd/default.nix
deleted file mode 100644
index 567699b6b3c6..000000000000
--- a/pkgs/development/tools/analysis/pmd/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-  makeWrapper,
-  openjdk,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pmd";
-  version = "6.55.0";
-
-  src = fetchurl {
-    url = "https://github.com/pmd/pmd/releases/download/pmd_releases/${version}/pmd-bin-${version}.zip";
-    hash = "sha256-Iaz5bUPLQNWRyszMHCCmb8eW6t32nqYYEllER7rHoR0=";
-  };
-
-  nativeBuildInputs = [
-    unzip
-    makeWrapper
-  ];
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 bin/run.sh $out/libexec/pmd
-    install -Dm644 lib/*.jar -t $out/lib/pmd
-
-    wrapProgram $out/libexec/pmd \
-        --prefix PATH : ${openjdk.jre}/bin \
-        --set LIB_DIR $out/lib/pmd
-
-    for app in pmd cpd cpdgui designer bgastviewer designerold ast-dump; do
-        makeWrapper $out/libexec/pmd $out/bin/$app --argv0 $app --add-flags $app
-    done
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Extensible cross-language static code analyzer";
-    homepage = "https://pmd.github.io/";
-    changelog = "https://pmd.github.io/pmd-${version}/pmd_release_notes.html";
-    platforms = platforms.unix;
-    license = with licenses; [
-      bsdOriginal
-      asl20
-    ];
-  };
-}
diff --git a/pkgs/development/tools/build-managers/rake/Gemfile b/pkgs/development/tools/build-managers/rake/Gemfile
deleted file mode 100644
index bd1ff6faa65c..000000000000
--- a/pkgs/development/tools/build-managers/rake/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'rake'
diff --git a/pkgs/development/tools/build-managers/rake/Gemfile.lock b/pkgs/development/tools/build-managers/rake/Gemfile.lock
deleted file mode 100644
index d553a75764ef..000000000000
--- a/pkgs/development/tools/build-managers/rake/Gemfile.lock
+++ /dev/null
@@ -1,13 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    rake (13.2.1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  rake
-
-BUNDLED WITH
-   2.5.6
diff --git a/pkgs/development/tools/build-managers/rake/default.nix b/pkgs/development/tools/build-managers/rake/default.nix
deleted file mode 100644
index 73dbe5bea416..000000000000
--- a/pkgs/development/tools/build-managers/rake/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "rake";
-  gemdir = ./.;
-  exes = [ "rake" ];
-
-  passthru.updateScript = bundlerUpdateScript "rake";
-
-  meta = with lib; {
-    description = "Software task management and build automation tool";
-    homepage = "https://github.com/ruby/rake";
-    license = with licenses; mit;
-    maintainers = with maintainers; [
-      manveru
-      nicknovitski
-    ];
-    platforms = platforms.unix;
-    mainProgram = "rake";
-  };
-}
diff --git a/pkgs/development/tools/build-managers/rake/gemset.nix b/pkgs/development/tools/build-managers/rake/gemset.nix
deleted file mode 100644
index 0cf78683c486..000000000000
--- a/pkgs/development/tools/build-managers/rake/gemset.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  rake = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "17850wcwkgi30p7yqh60960ypn7yibacjjha0av78zaxwvd3ijs6";
-      type = "gem";
-    };
-    version = "13.2.1";
-  };
-}
diff --git a/pkgs/development/tools/jazzy/Gemfile b/pkgs/development/tools/jazzy/Gemfile
deleted file mode 100644
index 27c230a9829a..000000000000
--- a/pkgs/development/tools/jazzy/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'jazzy'
diff --git a/pkgs/development/tools/jazzy/Gemfile.lock b/pkgs/development/tools/jazzy/Gemfile.lock
deleted file mode 100644
index 9a7af1a2f21b..000000000000
--- a/pkgs/development/tools/jazzy/Gemfile.lock
+++ /dev/null
@@ -1,136 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    CFPropertyList (3.0.7)
-      base64
-      nkf
-      rexml
-    activesupport (7.2.2.1)
-      base64
-      benchmark (>= 0.3)
-      bigdecimal
-      concurrent-ruby (~> 1.0, >= 1.3.1)
-      connection_pool (>= 2.2.5)
-      drb
-      i18n (>= 1.6, < 2)
-      logger (>= 1.4.2)
-      minitest (>= 5.1)
-      securerandom (>= 0.3)
-      tzinfo (~> 2.0, >= 2.0.5)
-    addressable (2.8.7)
-      public_suffix (>= 2.0.2, < 7.0)
-    algoliasearch (1.27.5)
-      httpclient (~> 2.8, >= 2.8.3)
-      json (>= 1.5.1)
-    atomos (0.1.3)
-    base64 (0.2.0)
-    benchmark (0.4.0)
-    bigdecimal (3.1.9)
-    claide (1.1.0)
-    cocoapods (1.16.2)
-      addressable (~> 2.8)
-      claide (>= 1.0.2, < 2.0)
-      cocoapods-core (= 1.16.2)
-      cocoapods-deintegrate (>= 1.0.3, < 2.0)
-      cocoapods-downloader (>= 2.1, < 3.0)
-      cocoapods-plugins (>= 1.0.0, < 2.0)
-      cocoapods-search (>= 1.0.0, < 2.0)
-      cocoapods-trunk (>= 1.6.0, < 2.0)
-      cocoapods-try (>= 1.1.0, < 2.0)
-      colored2 (~> 3.1)
-      escape (~> 0.0.4)
-      fourflusher (>= 2.3.0, < 3.0)
-      gh_inspector (~> 1.0)
-      molinillo (~> 0.8.0)
-      nap (~> 1.0)
-      ruby-macho (>= 2.3.0, < 3.0)
-      xcodeproj (>= 1.27.0, < 2.0)
-    cocoapods-core (1.16.2)
-      activesupport (>= 5.0, < 8)
-      addressable (~> 2.8)
-      algoliasearch (~> 1.0)
-      concurrent-ruby (~> 1.1)
-      fuzzy_match (~> 2.0.4)
-      nap (~> 1.0)
-      netrc (~> 0.11)
-      public_suffix (~> 4.0)
-      typhoeus (~> 1.0)
-    cocoapods-deintegrate (1.0.5)
-    cocoapods-downloader (2.1)
-    cocoapods-plugins (1.0.0)
-      nap
-    cocoapods-search (1.0.1)
-    cocoapods-trunk (1.6.0)
-      nap (>= 0.8, < 2.0)
-      netrc (~> 0.11)
-    cocoapods-try (1.2.0)
-    colored2 (3.1.2)
-    concurrent-ruby (1.3.5)
-    connection_pool (2.5.0)
-    drb (2.2.1)
-    escape (0.0.4)
-    ethon (0.16.0)
-      ffi (>= 1.15.0)
-    ffi (1.17.1)
-    fourflusher (2.3.1)
-    fuzzy_match (2.0.4)
-    gh_inspector (1.1.3)
-    httpclient (2.9.0)
-      mutex_m
-    i18n (1.14.7)
-      concurrent-ruby (~> 1.0)
-    jazzy (0.15.3)
-      cocoapods (~> 1.5)
-      mustache (~> 1.1)
-      open4 (~> 1.3)
-      redcarpet (~> 3.4)
-      rexml (>= 3.2.7, < 4.0)
-      rouge (>= 2.0.6, < 5.0)
-      sassc (~> 2.1)
-      sqlite3 (~> 1.3)
-      xcinvoke (~> 0.3.0)
-    json (2.10.2)
-    liferaft (0.0.6)
-    logger (1.6.6)
-    mini_portile2 (2.8.8)
-    minitest (5.25.5)
-    molinillo (0.8.0)
-    mustache (1.1.1)
-    mutex_m (0.3.0)
-    nanaimo (0.4.0)
-    nap (1.1.0)
-    netrc (0.11.0)
-    nkf (0.2.0)
-    open4 (1.3.4)
-    public_suffix (4.0.7)
-    redcarpet (3.6.1)
-    rexml (3.4.1)
-    rouge (4.5.1)
-    ruby-macho (2.5.1)
-    sassc (2.4.0)
-      ffi (~> 1.9)
-    securerandom (0.4.1)
-    sqlite3 (1.7.3)
-      mini_portile2 (~> 2.8.0)
-    typhoeus (1.4.1)
-      ethon (>= 0.9.0)
-    tzinfo (2.0.6)
-      concurrent-ruby (~> 1.0)
-    xcinvoke (0.3.0)
-      liferaft (~> 0.0.6)
-    xcodeproj (1.27.0)
-      CFPropertyList (>= 2.3.3, < 4.0)
-      atomos (~> 0.1.3)
-      claide (>= 1.0.2, < 2.0)
-      colored2 (~> 3.1)
-      nanaimo (~> 0.4.0)
-      rexml (>= 3.3.6, < 4.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  jazzy
-
-BUNDLED WITH
-   2.6.2
diff --git a/pkgs/development/tools/jazzy/default.nix b/pkgs/development/tools/jazzy/default.nix
deleted file mode 100644
index ef04d10d5c4a..000000000000
--- a/pkgs/development/tools/jazzy/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "jazzy";
-  gemdir = ./.;
-  exes = [ "jazzy" ];
-
-  passthru.updateScript = bundlerUpdateScript "jazzy";
-
-  meta = with lib; {
-    description = "Command-line utility that generates documentation for Swift or Objective-C";
-    homepage = "https://github.com/realm/jazzy";
-    license = licenses.mit;
-    platforms = platforms.darwin;
-    maintainers = with maintainers; [
-      peterromfeldhk
-      nicknovitski
-    ];
-  };
-}
diff --git a/pkgs/development/tools/jazzy/gemset.nix b/pkgs/development/tools/jazzy/gemset.nix
deleted file mode 100644
index ca2158e579fe..000000000000
--- a/pkgs/development/tools/jazzy/gemset.nix
+++ /dev/null
@@ -1,637 +0,0 @@
-{
-  activesupport = {
-    dependencies = [
-      "base64"
-      "benchmark"
-      "bigdecimal"
-      "concurrent-ruby"
-      "connection_pool"
-      "drb"
-      "i18n"
-      "logger"
-      "minitest"
-      "securerandom"
-      "tzinfo"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1xa7hr4gp2p86ly6n1j2skyx8pfg6yi621kmnh7zhxr9m7wcnaw4";
-      type = "gem";
-    };
-    version = "7.2.2.1";
-  };
-  addressable = {
-    dependencies = [ "public_suffix" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0cl2qpvwiffym62z991ynks7imsm87qmgxf0yfsmlwzkgi9qcaa6";
-      type = "gem";
-    };
-    version = "2.8.7";
-  };
-  algoliasearch = {
-    dependencies = [
-      "httpclient"
-      "json"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0ly8zsgvih540xmxr098hsngv61cf119wf28q5hbvi1f7kgwvh96";
-      type = "gem";
-    };
-    version = "1.27.5";
-  };
-  atomos = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "17vq6sjyswr5jfzwdccw748kgph6bdw30bakwnn6p8sl4hpv4hvx";
-      type = "gem";
-    };
-    version = "0.1.3";
-  };
-  base64 = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "01qml0yilb9basf7is2614skjp8384h2pycfx86cr8023arfj98g";
-      type = "gem";
-    };
-    version = "0.2.0";
-  };
-  benchmark = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0jl71qcgamm96dzyqk695j24qszhcc7liw74qc83fpjljp2gh4hg";
-      type = "gem";
-    };
-    version = "0.4.0";
-  };
-  bigdecimal = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1k6qzammv9r6b2cw3siasaik18i6wjc5m0gw5nfdc6jj64h79z1g";
-      type = "gem";
-    };
-    version = "3.1.9";
-  };
-  CFPropertyList = {
-    dependencies = [
-      "base64"
-      "nkf"
-      "rexml"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0k1w5i4lb1z941m7ds858nly33f3iv12wvr1zav5x3fa99hj2my4";
-      type = "gem";
-    };
-    version = "3.0.7";
-  };
-  claide = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0bpqhc0kqjp1bh9b7ffc395l9gfls0337rrhmab4v46ykl45qg3d";
-      type = "gem";
-    };
-    version = "1.1.0";
-  };
-  cocoapods = {
-    dependencies = [
-      "addressable"
-      "claide"
-      "cocoapods-core"
-      "cocoapods-deintegrate"
-      "cocoapods-downloader"
-      "cocoapods-plugins"
-      "cocoapods-search"
-      "cocoapods-trunk"
-      "cocoapods-try"
-      "colored2"
-      "escape"
-      "fourflusher"
-      "gh_inspector"
-      "molinillo"
-      "nap"
-      "ruby-macho"
-      "xcodeproj"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0phyvpx78jlrpvldbxjmzq92mfx6l66va2fz2s5xpwrdydhciw8g";
-      type = "gem";
-    };
-    version = "1.16.2";
-  };
-  cocoapods-core = {
-    dependencies = [
-      "activesupport"
-      "addressable"
-      "algoliasearch"
-      "concurrent-ruby"
-      "fuzzy_match"
-      "nap"
-      "netrc"
-      "public_suffix"
-      "typhoeus"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0ay1dwjg79rfa6mbfyy96in0k364dgn7s8ps6v7n07k9432bbcab";
-      type = "gem";
-    };
-    version = "1.16.2";
-  };
-  cocoapods-deintegrate = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "18pnng0lv5z6kpp8hnki0agdxx979iq6hxkfkglsyqzmir22lz2i";
-      type = "gem";
-    };
-    version = "1.0.5";
-  };
-  cocoapods-downloader = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ldnwwsx44i2xsdmsmyz9xrar19lfy5s5xslvral1p3674dvwvmv";
-      type = "gem";
-    };
-    version = "2.1";
-  };
-  cocoapods-plugins = {
-    dependencies = [ "nap" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "16na82sfyc8801qs1n22nwq486s4j7yj6rj7fcp8cbxmj371fpbj";
-      type = "gem";
-    };
-    version = "1.0.0";
-  };
-  cocoapods-search = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "12amy0nknv09bvzix8bkmcjn996c50c4ms20v2dl7v8rcw73n4qv";
-      type = "gem";
-    };
-    version = "1.0.1";
-  };
-  cocoapods-trunk = {
-    dependencies = [
-      "nap"
-      "netrc"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0cgdx7z9psxxrsa13fk7qc9i6jskrwcafhrdz94avzia2y6dlnsz";
-      type = "gem";
-    };
-    version = "1.6.0";
-  };
-  cocoapods-try = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1znyp625rql37ivb5rk9fk9564cmax8icxfr041ysivpdrn98nql";
-      type = "gem";
-    };
-    version = "1.2.0";
-  };
-  colored2 = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0jlbqa9q4mvrm73aw9mxh23ygzbjiqwisl32d8szfb5fxvbjng5i";
-      type = "gem";
-    };
-    version = "3.1.2";
-  };
-  concurrent-ruby = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ipbrgvf0pp6zxdk5ascp6i29aybz2bx9wdrlchjmpx6mhvkwfw1";
-      type = "gem";
-    };
-    version = "1.3.5";
-  };
-  connection_pool = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1z7bag6zb2vwi7wp2bkdkmk7swkj6zfnbsnc949qq0wfsgw94fr3";
-      type = "gem";
-    };
-    version = "2.5.0";
-  };
-  drb = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0h5kbj9hvg5hb3c7l425zpds0vb42phvln2knab8nmazg2zp5m79";
-      type = "gem";
-    };
-    version = "2.2.1";
-  };
-  escape = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0sa1xkfc9jvkwyw1jbz3jhkq0ms1zrvswi6mmfiwcisg5fp497z4";
-      type = "gem";
-    };
-    version = "0.0.4";
-  };
-  ethon = {
-    dependencies = [ "ffi" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "17ix0mijpsy3y0c6ywrk5ibarmvqzjsirjyprpsy3hwax8fdm85v";
-      type = "gem";
-    };
-    version = "0.16.0";
-  };
-  ffi = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0fgwn1grxf4zxmyqmb9i4z2hr111585n9jnk17y6y7hhs7dv1xi6";
-      type = "gem";
-    };
-    version = "1.17.1";
-  };
-  fourflusher = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1afabh3g3gwj0ad53fs62waks815xcckf7pkci76l6vrghffcg8v";
-      type = "gem";
-    };
-    version = "2.3.1";
-  };
-  fuzzy_match = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "19gw1ifsgfrv7xdi6n61658vffgm1867f4xdqfswb2b5h6alzpmm";
-      type = "gem";
-    };
-    version = "2.0.4";
-  };
-  gh_inspector = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0f8r9byajj3bi2c7c5sqrc7m0zrv3nblfcd4782lw5l73cbsgk04";
-      type = "gem";
-    };
-    version = "1.1.3";
-  };
-  httpclient = {
-    dependencies = [ "mutex_m" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1j4qwj1nv66v3n9s4xqf64x2galvjm630bwa5xngicllwic5jr2b";
-      type = "gem";
-    };
-    version = "2.9.0";
-  };
-  i18n = {
-    dependencies = [ "concurrent-ruby" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "03sx3ahz1v5kbqjwxj48msw3maplpp2iyzs22l4jrzrqh4zmgfnf";
-      type = "gem";
-    };
-    version = "1.14.7";
-  };
-  jazzy = {
-    dependencies = [
-      "cocoapods"
-      "mustache"
-      "open4"
-      "redcarpet"
-      "rexml"
-      "rouge"
-      "sassc"
-      "sqlite3"
-      "xcinvoke"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1rv6fy1g1iy4aaq421mxcfqwsry0ca5z3cs0ds8aklfrbw008mpm";
-      type = "gem";
-    };
-    version = "0.15.3";
-  };
-  json = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "01lbdaizhkxmrw4y8j3wpvsryvnvzmg0pfs56c52laq2jgdfmq1l";
-      type = "gem";
-    };
-    version = "2.10.2";
-  };
-  liferaft = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1kasbbx84gzsxx8w8bgr6xjg43h9bvzzaqg7si8jirnja8yc27k3";
-      type = "gem";
-    };
-    version = "0.0.6";
-  };
-  logger = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "05s008w9vy7is3njblmavrbdzyrwwc1fsziffdr58w9pwqj8sqfx";
-      type = "gem";
-    };
-    version = "1.6.6";
-  };
-  mini_portile2 = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0x8asxl83msn815lwmb2d7q5p29p7drhjv5va0byhk60v9n16iwf";
-      type = "gem";
-    };
-    version = "2.8.8";
-  };
-  minitest = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0mn7q9yzrwinvfvkyjiz548a4rmcwbmz2fn9nyzh4j1snin6q6rr";
-      type = "gem";
-    };
-    version = "5.25.5";
-  };
-  molinillo = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0p846facmh1j5xmbrpgzadflspvk7bzs3sykrh5s7qi4cdqz5gzg";
-      type = "gem";
-    };
-    version = "0.8.0";
-  };
-  mustache = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1l0p4wx15mi3wnamfv92ipkia4nsx8qi132c6g51jfdma3fiz2ch";
-      type = "gem";
-    };
-    version = "1.1.1";
-  };
-  mutex_m = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0l875dw0lk7b2ywa54l0wjcggs94vb7gs8khfw9li75n2sn09jyg";
-      type = "gem";
-    };
-    version = "0.3.0";
-  };
-  nanaimo = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "08q73nchv8cpk28h1sdnf5z6a862fcf4mxy1d58z25xb3dankw7s";
-      type = "gem";
-    };
-    version = "0.4.0";
-  };
-  nap = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0xm5xssxk5s03wjarpipfm39qmgxsalb46v1prsis14x1xk935ll";
-      type = "gem";
-    };
-    version = "1.1.0";
-  };
-  netrc = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0gzfmcywp1da8nzfqsql2zqi648mfnx6qwkig3cv36n9m0yy676y";
-      type = "gem";
-    };
-    version = "0.11.0";
-  };
-  nkf = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "09piyp2pd74klb9wcn0zw4mb5l0k9wzwppxggxi1yi95l2ym3hgv";
-      type = "gem";
-    };
-    version = "0.2.0";
-  };
-  open4 = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1cgls3f9dlrpil846q0w7h66vsc33jqn84nql4gcqkk221rh7px1";
-      type = "gem";
-    };
-    version = "1.3.4";
-  };
-  public_suffix = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1f3knlwfwm05sfbaihrxm4g772b79032q14c16q4b38z8bi63qcb";
-      type = "gem";
-    };
-    version = "4.0.7";
-  };
-  redcarpet = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0iglapqs4av4za9yfaac0lna7s16fq2xn36wpk380m55d8792i6l";
-      type = "gem";
-    };
-    version = "3.6.1";
-  };
-  rexml = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
-      type = "gem";
-    };
-    version = "3.4.1";
-  };
-  rouge = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1pchwrkr0994v7mh054lcp0na3bk3mj2sk0dc33bn6bhxrnirj1a";
-      type = "gem";
-    };
-    version = "4.5.1";
-  };
-  ruby-macho = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1jgmhj4srl7cck1ipbjys6q4klcs473gq90bm59baw4j1wpfaxch";
-      type = "gem";
-    };
-    version = "2.5.1";
-  };
-  sassc = {
-    dependencies = [ "ffi" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0gpqv48xhl8mb8qqhcifcp0pixn206a7imc07g48armklfqa4q2c";
-      type = "gem";
-    };
-    version = "2.4.0";
-  };
-  securerandom = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1cd0iriqfsf1z91qg271sm88xjnfd92b832z49p1nd542ka96lfc";
-      type = "gem";
-    };
-    version = "0.4.1";
-  };
-  sqlite3 = {
-    dependencies = [ "mini_portile2" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "073hd24qwx9j26cqbk0jma0kiajjv9fb8swv9rnz8j4mf0ygcxzs";
-      type = "gem";
-    };
-    version = "1.7.3";
-  };
-  typhoeus = {
-    dependencies = [ "ethon" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0z7gamf6s83wy0yqms3bi4srirn3fc0lc7n65lqanidxcj1xn5qw";
-      type = "gem";
-    };
-    version = "1.4.1";
-  };
-  tzinfo = {
-    dependencies = [ "concurrent-ruby" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "16w2g84dzaf3z13gxyzlzbf748kylk5bdgg3n1ipvkvvqy685bwd";
-      type = "gem";
-    };
-    version = "2.0.6";
-  };
-  xcinvoke = {
-    dependencies = [ "liferaft" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "16pyq7wvx2c0fywrqxk3vg6psa3yjhbd7hw7hv2mjim6myjkdsb7";
-      type = "gem";
-    };
-    version = "0.3.0";
-  };
-  xcodeproj = {
-    dependencies = [
-      "CFPropertyList"
-      "atomos"
-      "claide"
-      "colored2"
-      "nanaimo"
-      "rexml"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1lslz1kfb8jnd1ilgg02qx0p0y6yiq8wwk84mgg2ghh58lxsgiwc";
-      type = "gem";
-    };
-    version = "1.27.0";
-  };
-}
diff --git a/pkgs/development/tools/sqlint/Gemfile b/pkgs/development/tools/sqlint/Gemfile
deleted file mode 100644
index 7f045baeaa01..000000000000
--- a/pkgs/development/tools/sqlint/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'sqlint'
diff --git a/pkgs/development/tools/sqlint/Gemfile.lock b/pkgs/development/tools/sqlint/Gemfile.lock
deleted file mode 100644
index 9359528117d1..000000000000
--- a/pkgs/development/tools/sqlint/Gemfile.lock
+++ /dev/null
@@ -1,17 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    google-protobuf (3.25.5)
-    pg_query (4.2.3)
-      google-protobuf (>= 3.22.3)
-    sqlint (0.3.0)
-      pg_query (>= 1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  sqlint
-
-BUNDLED WITH
-   2.4.20
diff --git a/pkgs/development/tools/sqlint/default.nix b/pkgs/development/tools/sqlint/default.nix
deleted file mode 100644
index a78c35ac1ecb..000000000000
--- a/pkgs/development/tools/sqlint/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "sqlint";
-  gemdir = ./.;
-
-  exes = [ "sqlint" ];
-
-  passthru.updateScript = bundlerUpdateScript "sqlint";
-
-  meta = with lib; {
-    description = "Simple SQL linter";
-    homepage = "https://github.com/purcell/sqlint";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      ariutta
-      nicknovitski
-      purcell
-    ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/tools/sqlint/gemset.nix b/pkgs/development/tools/sqlint/gemset.nix
deleted file mode 100644
index dd8ce2f48e5c..000000000000
--- a/pkgs/development/tools/sqlint/gemset.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  google-protobuf = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0fanhdf3vzghma51w1hqpp8s585mwzxgqkwvxj5is4q9j0pgwcs3";
-      type = "gem";
-    };
-    version = "3.25.5";
-  };
-  pg_query = {
-    dependencies = [ "google-protobuf" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "15ynrzqsmmbmxib8ri8n9k6z3l6rwd91j7y1mghm33nfgdf9bj8w";
-      type = "gem";
-    };
-    version = "4.2.3";
-  };
-  sqlint = {
-    dependencies = [ "pg_query" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "06gljzjhbfvxs85699jr1p7y2j8hhi629kfarad7yjqy7ssl541n";
-      type = "gem";
-    };
-    version = "0.3.0";
-  };
-}
diff --git a/pkgs/servers/computing/torque/default.nix b/pkgs/servers/computing/torque/default.nix
deleted file mode 100644
index 49210ab7179a..000000000000
--- a/pkgs/servers/computing/torque/default.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-
-  autoreconfHook,
-  pkg-config,
-  flex,
-  bison,
-
-  openssl,
-  groff,
-  libxml2,
-  util-linux,
-  libtool,
-  which,
-  coreutils,
-  boost,
-  zlib,
-}:
-
-stdenv.mkDerivation {
-  pname = "torque";
-  version = "6.1.3h2";
-
-  src = fetchFromGitHub {
-    owner = "adaptivecomputing";
-    repo = "torque";
-    # branch 6.1.3h2, as they aren't pushing tags
-    # https://github.com/adaptivecomputing/torque/issues/467
-    rev = "458883319157cfc5c509046d09f9eb8e68e8d398";
-    sha256 = "1b56bc5j9wg87kcywzmhf7234byyrwax9v1pqsr9xmv2x7saakrr";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    flex
-    bison
-    libxml2
-  ];
-
-  buildInputs = [
-    openssl
-    groff
-    libxml2
-    util-linux
-    libtool
-    which
-    boost
-    zlib
-  ];
-
-  enableParallelBuilding = true;
-
-  # added to fix build with gcc7
-  env.NIX_CFLAGS_COMPILE = "-Wno-error -fpermissive";
-
-  postPatch = ''
-    substituteInPlace Makefile.am \
-      --replace-fail "contrib/init.d contrib/systemd" ""
-    substituteInPlace src/cmds/Makefile.am \
-      --replace-fail "/etc/" "$out/etc/"
-    substituteInPlace src/mom_rcp/pathnames.h \
-      --replace-fail /bin/cp ${coreutils}/bin/cp
-    substituteInPlace src/resmom/requests.c \
-      --replace-fail /bin/cp ${coreutils}/bin/cp
-  '';
-
-  preConfigure = ''
-    # fix broken libxml2 detection
-    sed -i '/xmlLib\=/c\xmlLib=xml2' ./configure
-
-    for s in fifo cray_t3e dec_cluster msic_cluster sgi_origin umn_cluster; do
-      substituteInPlace src/scheduler.cc/samples/$s/Makefile.in \
-        --replace-fail "schedprivdir = " "schedprivdir = $out/"
-    done
-
-    for f in $(find ./ -name Makefile.in); do
-      echo patching $f...
-      sed -i $f -e '/PBS_MKDIRS/d' -e '/chmod u+s/d'
-    done
-
-    patchShebangs buildutils
-  '';
-
-  postInstall = ''
-    install -Dm755 torque.setup buildutils/pbs_mkdirs -t $out/bin/
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/adaptivecomputing/torque";
-    description = "Resource management system for submitting and controlling jobs on supercomputers, clusters, and grids";
-    platforms = platforms.linux;
-    license = "TORQUEv1.1";
-  };
-}
diff --git a/pkgs/servers/irc/solanum/default.nix b/pkgs/servers/irc/solanum/default.nix
deleted file mode 100644
index 796809cf5173..000000000000
--- a/pkgs/servers/irc/solanum/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoconf,
-  automake,
-  libtool,
-  bison,
-  fetchFromGitHub,
-  flex,
-  lksctp-tools,
-  openssl,
-  pkg-config,
-  sqlite,
-  util-linux,
-  unstableGitUpdater,
-  nixosTests,
-}:
-
-stdenv.mkDerivation {
-  pname = "solanum";
-  version = "0-unstable-2025-07-20";
-
-  src = fetchFromGitHub {
-    owner = "solanum-ircd";
-    repo = "solanum";
-    rev = "7feda92636c9d5b5e7decceee1273dd18b6cc31b";
-    hash = "sha256-cfDwdE2CA69dSg59Sn1TKk3OWxvoTIm/KCiKfgzokVU=";
-  };
-
-  patches = [
-    ./dont-create-logdir.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace include/defaults.h --replace 'ETCPATH "' '"/etc/solanum'
-  '';
-
-  preConfigure = ''
-    ./autogen.sh
-  '';
-
-  configureFlags = [
-    "--enable-epoll"
-    "--enable-ipv6"
-    "--enable-openssl=${openssl.dev}"
-    "--with-program-prefix=solanum-"
-    "--localstatedir=/var/lib"
-    "--with-rundir=/run"
-    "--with-logdir=/var/log"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux) [
-    "--enable-sctp=${lksctp-tools.out}/lib"
-  ];
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    libtool
-    bison
-    flex
-    pkg-config
-    util-linux
-  ];
-
-  buildInputs = [
-    openssl
-    sqlite
-  ];
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  enableParallelBuilding = true;
-  # Missing install depends:
-  #   ...-binutils-2.40/bin/ld: cannot find ./.libs/libircd.so: No such file or directory
-  #   collect2: error: ld returned 1 exit status
-  #   make[4]: *** [Makefile:634: solanum] Error 1
-  enableParallelInstalling = false;
-
-  passthru = {
-    tests = { inherit (nixosTests) solanum; };
-    updateScript = unstableGitUpdater { };
-  };
-
-  meta = with lib; {
-    description = "IRCd for unified networks";
-    homepage = "https://github.com/solanum-ircd/solanum";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ hexa ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/servers/irc/solanum/dont-create-logdir.patch b/pkgs/servers/irc/solanum/dont-create-logdir.patch
deleted file mode 100644
index e348dd7b85ba..000000000000
--- a/pkgs/servers/irc/solanum/dont-create-logdir.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/Makefile.am b/Makefile.am
-index 19e7b396..21093521 100644
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -35,9 +35,6 @@ include/serno.h:
- 		echo '#define DATECODE 0UL' >>include/serno.h; \
- 	fi
- 
--install-data-hook:
--	test -d ${DESTDIR}${logdir} || mkdir -p ${DESTDIR}${logdir}
--
- install-exec-hook:
- 	rm -f ${DESTDIR}${libdir}/*.la
- 	rm -f ${DESTDIR}${moduledir}/*.la
diff --git a/pkgs/servers/roapi/http.nix b/pkgs/servers/roapi/http.nix
deleted file mode 100644
index 7ad954a2d343..000000000000
--- a/pkgs/servers/roapi/http.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-}:
-let
-  pname = "roapi-http";
-  version = "0.6.0";
-  target = lib.optionalString stdenv.hostPlatform.isDarwin "apple-darwin";
-in
-# TODO build from source, currently compilation fails on darwin on snmalloc with
-#  ./mem/../ds/../pal/pal_apple.h:277:64: error: use of undeclared identifier 'kCCSuccess'
-#            reinterpret_cast<void*>(&result), sizeof(result)) != kCCSuccess)
-#
-# rustPlatform.buildRustPackage {
-#   pname = "roapi-http";
-#   inherit version;
-
-#   src = fetchFromGitHub {
-#     owner = "roapi";
-#     repo = "roapi";
-#     rev = "roapi-http-v${version}";
-#     sha256 = "sha256-qHAO3h+TTCQQ7vdd4CoXVGfKZ1fIxTWKqbUNnRsJaok=";
-#   };
-
-#   cargoHash = "sha256-qDJKC6MXeKerPFwJsNND3WkziFtGkTvCgVEsdPbBGAo=";
-
-#   buildAndTestSubdir = "roapi-http";
-
-#   nativeBuildInputs = [ cmake ];
-
-stdenv.mkDerivation rec {
-  inherit pname version;
-
-  src = fetchurl {
-    url = "https://github.com/roapi/roapi/releases/download/${pname}-v${version}/${pname}-${target}.tar.gz";
-    sha256 = "sha256-lv6BHg/LkrOlyq8D1udAYW8/AbZRb344YCcVnwo3ZHk=";
-  };
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    tar xvzf $src
-    mkdir -p "$out/bin"
-    cp roapi-http $out/bin
-  '';
-
-  meta = with lib; {
-    description = "Create full-fledged APIs for static datasets without writing a single line of code";
-    homepage = "https://roapi.github.io/docs/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ happysalada ];
-    platforms = platforms.darwin;
-  };
-}
diff --git a/pkgs/servers/sickbeard/patches/override-python-version-check.patch b/pkgs/servers/sickbeard/patches/override-python-version-check.patch
deleted file mode 100644
index 983058660498..000000000000
--- a/pkgs/servers/sickbeard/patches/override-python-version-check.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/sickgear.py b/sickgear.py
-index c37e2b01..d69704a3 100755
---- a/sickgear.py
-+++ b/sickgear.py
-@@ -41,10 +41,7 @@ versions = [((3, 8, 0), (3, 8, 16)),
-             ((3, 10, 0), (3, 11, 3))]  # inclusive version ranges
- if not any(list(map(lambda v: v[0] <= sys.version_info[:3] <= v[1], versions))) and not int(os.environ.get('PYT', 0)):
-     major, minor, micro = sys.version_info[:3]
--    print('Python %s.%s.%s detected.' % (major, minor, micro))
--    print('Sorry, SickGear requires a Python version %s' % ', '.join(map(
--        lambda r: '%s - %s' % tuple(map(lambda v: str(v).replace(',', '.')[1:-1], r)), versions)))
--    sys.exit(1)
-+    pass
- 
- sys.path.insert(1, os.path.abspath(os.path.join(os.path.dirname(__file__), 'lib')))
- is_win = 'win' == sys.platform[0:3]
diff --git a/pkgs/servers/sickbeard/sickgear.nix b/pkgs/servers/sickbeard/sickgear.nix
deleted file mode 100644
index 2589b6f97c28..000000000000
--- a/pkgs/servers/sickbeard/sickgear.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python3,
-  makeWrapper,
-  libarchive,
-}:
-
-let
-  pythonEnv = python3.withPackages (
-    ps: with ps; [
-      cheetah3
-      lxml
-    ]
-  );
-in
-stdenv.mkDerivation rec {
-  pname = "sickgear";
-  version = "3.33.2";
-
-  src = fetchFromGitHub {
-    owner = "SickGear";
-    repo = "SickGear";
-    rev = "release_${version}";
-    hash = "sha256-8cynBaVbFDI1hNwP03crkOf8Av+NCWr0xJLsZJpHLGs=";
-  };
-
-  patches = [
-    ./patches/override-python-version-check.patch
-  ];
-
-  dontBuild = true;
-  doCheck = false;
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
-    pythonEnv
-    libarchive
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin $out/opt/sickgear
-    cp -R {autoProcessTV,gui,lib,sickgear,sickgear.py} $out/opt/sickgear/
-
-    makeWrapper $out/opt/sickgear/sickgear.py $out/bin/sickgear \
-      --suffix PATH : ${lib.makeBinPath [ libarchive ]}
-  '';
-
-  meta = with lib; {
-    description = "Most reliable stable TV fork of the great Sick-Beard to fully automate TV enjoyment with innovation";
-    mainProgram = "sickgear";
-    license = licenses.gpl3;
-    homepage = "https://github.com/SickGear/SickGear";
-    maintainers = with lib.maintainers; [ rembo10 ];
-  };
-}
diff --git a/pkgs/tools/misc/t/Gemfile b/pkgs/tools/misc/t/Gemfile
deleted file mode 100644
index 29813d30ba6b..000000000000
--- a/pkgs/tools/misc/t/Gemfile
+++ /dev/null
@@ -1,6 +0,0 @@
-source "https://rubygems.org"
-
-gem 't'
-# Needed because the twitter gem changed API.
-# https://github.com/sferik/t/issues/402
-gem 'twitter', '~> 6.1.0'
diff --git a/pkgs/tools/misc/t/Gemfile.lock b/pkgs/tools/misc/t/Gemfile.lock
deleted file mode 100644
index 9555e08f9715..000000000000
--- a/pkgs/tools/misc/t/Gemfile.lock
+++ /dev/null
@@ -1,65 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    addressable (2.6.0)
-      public_suffix (>= 2.0.2, < 4.0)
-    buftok (0.2.0)
-    domain_name (0.5.20180417)
-      unf (>= 0.0.5, < 1.0.0)
-    equalizer (0.0.11)
-    faraday (0.11.0)
-      multipart-post (>= 1.2, < 3)
-    geokit (1.13.1)
-    htmlentities (4.3.4)
-    http (2.2.2)
-      addressable (~> 2.3)
-      http-cookie (~> 1.0)
-      http-form_data (~> 1.0.1)
-      http_parser.rb (~> 0.6.0)
-    http-cookie (1.0.3)
-      domain_name (~> 0.5)
-    http-form_data (1.0.3)
-    http_parser.rb (0.6.0)
-    launchy (2.4.3)
-      addressable (~> 2.3)
-    memoizable (0.4.2)
-      thread_safe (~> 0.3, >= 0.3.1)
-    multipart-post (2.0.0)
-    naught (1.1.0)
-    oauth (0.5.4)
-    public_suffix (3.0.3)
-    retryable (2.0.4)
-    simple_oauth (0.3.1)
-    t (3.1.0)
-      geokit (~> 1.9)
-      htmlentities (~> 4.3)
-      launchy (~> 2.4)
-      oauth (~> 0.5.1)
-      retryable (~> 2.0)
-      thor (>= 0.19.1, < 2)
-      twitter (~> 6.0)
-    thor (0.20.3)
-    thread_safe (0.3.6)
-    twitter (6.1.0)
-      addressable (~> 2.5)
-      buftok (~> 0.2.0)
-      equalizer (= 0.0.11)
-      faraday (~> 0.11.0)
-      http (~> 2.1)
-      http_parser.rb (~> 0.6.0)
-      memoizable (~> 0.4.2)
-      naught (~> 1.1)
-      simple_oauth (~> 0.3.1)
-    unf (0.1.4)
-      unf_ext
-    unf_ext (0.0.7.6)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  t
-  twitter (~> 6.1.0)
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/tools/misc/t/default.nix b/pkgs/tools/misc/t/default.nix
deleted file mode 100644
index 2662a072b7ec..000000000000
--- a/pkgs/tools/misc/t/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "t";
-  gemdir = ./.;
-  exes = [ "t" ];
-
-  passthru.updateScript = bundlerUpdateScript "t";
-
-  meta = with lib; {
-    description = "Command-line power tool for Twitter";
-    homepage = "http://sferik.github.io/t/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      offline
-      manveru
-      nicknovitski
-    ];
-    platforms = platforms.unix;
-    mainProgram = "t";
-  };
-}
diff --git a/pkgs/tools/misc/t/gemset.nix b/pkgs/tools/misc/t/gemset.nix
deleted file mode 100644
index a742b7b1accd..000000000000
--- a/pkgs/tools/misc/t/gemset.nix
+++ /dev/null
@@ -1,285 +0,0 @@
-{
-  addressable = {
-    dependencies = [ "public_suffix" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0bcm2hchn897xjhqj9zzsxf3n9xhddymj4lsclz508f4vw3av46l";
-      type = "gem";
-    };
-    version = "2.6.0";
-  };
-  buftok = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1rzsy1vy50v55x9z0nivf23y0r9jkmq6i130xa75pq9i8qrn1mxs";
-      type = "gem";
-    };
-    version = "0.2.0";
-  };
-  domain_name = {
-    dependencies = [ "unf" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0abdlwb64ns7ssmiqhdwgl27ly40x2l27l8hs8hn0z4kb3zd2x3v";
-      type = "gem";
-    };
-    version = "0.5.20180417";
-  };
-  equalizer = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1kjmx3fygx8njxfrwcmn7clfhjhb6bvv3scy2lyyi0wqyi3brra4";
-      type = "gem";
-    };
-    version = "0.0.11";
-  };
-  faraday = {
-    dependencies = [ "multipart-post" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "18p1csdivgwmshfw3mb698a3bn0yrykg30khk5qxjf6n168g91jr";
-      type = "gem";
-    };
-    version = "0.11.0";
-  };
-  geokit = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0mvdpbx88wflqqrcrfa54a5sckvj2sqzm304p7ji3c06frbhmxw8";
-      type = "gem";
-    };
-    version = "1.13.1";
-  };
-  htmlentities = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1nkklqsn8ir8wizzlakncfv42i32wc0w9hxp00hvdlgjr7376nhj";
-      type = "gem";
-    };
-    version = "4.3.4";
-  };
-  http = {
-    dependencies = [
-      "addressable"
-      "http-cookie"
-      "http-form_data"
-      "http_parser.rb"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1kcd9qp8vm1rkyp7gfh8j0dbl3zpi97vz2vbhpbcsdsa7l21a59r";
-      type = "gem";
-    };
-    version = "2.2.2";
-  };
-  http-cookie = {
-    dependencies = [ "domain_name" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "004cgs4xg5n6byjs7qld0xhsjq3n6ydfh897myr2mibvh6fjc49g";
-      type = "gem";
-    };
-    version = "1.0.3";
-  };
-  http-form_data = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0j8dwwbfpf8kc0lcsqcgy29lflszd1x4d7kc0f7227892m7r6y0m";
-      type = "gem";
-    };
-    version = "1.0.3";
-  };
-  "http_parser.rb" = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "15nidriy0v5yqfjsgsra51wmknxci2n2grliz78sf9pga3n0l7gi";
-      type = "gem";
-    };
-    version = "0.6.0";
-  };
-  launchy = {
-    dependencies = [ "addressable" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "190lfbiy1vwxhbgn4nl4dcbzxvm049jwc158r2x7kq3g5khjrxa2";
-      type = "gem";
-    };
-    version = "2.4.3";
-  };
-  memoizable = {
-    dependencies = [ "thread_safe" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0v42bvghsvfpzybfazl14qhkrjvx0xlmxz0wwqc960ga1wld5x5c";
-      type = "gem";
-    };
-    version = "0.4.2";
-  };
-  multipart-post = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "09k0b3cybqilk1gwrwwain95rdypixb2q9w65gd44gfzsd84xi1x";
-      type = "gem";
-    };
-    version = "2.0.0";
-  };
-  naught = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1wwjx35zgbc0nplp8a866iafk4zsrbhwwz4pav5gydr2wm26nksg";
-      type = "gem";
-    };
-    version = "1.1.0";
-  };
-  oauth = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1zszdg8q1b135z7l7crjj234k4j0m347hywp5kj6zsq7q78pw09y";
-      type = "gem";
-    };
-    version = "0.5.4";
-  };
-  public_suffix = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "08q64b5br692dd3v0a9wq9q5dvycc6kmiqmjbdxkxbfizggsvx6l";
-      type = "gem";
-    };
-    version = "3.0.3";
-  };
-  retryable = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1pxv5xgr08s9gv5npj7h3raxibywznrv2wcrb85ibhlhzgzcxggf";
-      type = "gem";
-    };
-    version = "2.0.4";
-  };
-  simple_oauth = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0dw9ii6m7wckml100xhjc6vxpjcry174lbi9jz5v7ibjr3i94y8l";
-      type = "gem";
-    };
-    version = "0.3.1";
-  };
-  t = {
-    dependencies = [
-      "geokit"
-      "htmlentities"
-      "launchy"
-      "oauth"
-      "retryable"
-      "thor"
-      "twitter"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0qj5zqc819yiscqbyb93alxillyli5ajvrr4gzq52clgkvyap7bd";
-      type = "gem";
-    };
-    version = "3.1.0";
-  };
-  thor = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1yhrnp9x8qcy5vc7g438amd5j9sw83ih7c30dr6g6slgw9zj3g29";
-      type = "gem";
-    };
-    version = "0.20.3";
-  };
-  thread_safe = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0nmhcgq6cgz44srylra07bmaw99f5271l0dpsvl5f75m44l0gmwy";
-      type = "gem";
-    };
-    version = "0.3.6";
-  };
-  twitter = {
-    dependencies = [
-      "addressable"
-      "buftok"
-      "equalizer"
-      "faraday"
-      "http"
-      "http_parser.rb"
-      "memoizable"
-      "naught"
-      "simple_oauth"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1l9zv0pg0q4mgcxyhzk2fj57bcs907mbargdr9l0ccnp6xi5sp8v";
-      type = "gem";
-    };
-    version = "6.1.0";
-  };
-  unf = {
-    dependencies = [ "unf_ext" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0bh2cf73i2ffh4fcpdn9ir4mhq8zi50ik0zqa1braahzadx536a9";
-      type = "gem";
-    };
-    version = "0.1.4";
-  };
-  unf_ext = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ll6w64ibh81qwvjx19h8nj7mngxgffg7aigjx11klvf5k2g4nxf";
-      type = "gem";
-    };
-    version = "0.0.7.6";
-  };
-}
diff --git a/pkgs/tools/package-management/nix-pin/default.nix b/pkgs/tools/package-management/nix-pin/default.nix
deleted file mode 100644
index b249652e9819..000000000000
--- a/pkgs/tools/package-management/nix-pin/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  pkgs,
-  stdenv,
-  fetchFromGitHub,
-  python3,
-  nix,
-  git,
-  makeWrapper,
-  runtimeShell,
-}:
-let
-  self = stdenv.mkDerivation rec {
-    pname = "nix-pin";
-    version = "0.4.0";
-    src = fetchFromGitHub {
-      owner = "timbertson";
-      repo = "nix-pin";
-      rev = "version-${version}";
-      sha256 = "1pccvc0iqapms7kidrh09g5fdx44x622r5l9k7bkmssp3v4c68vy";
-    };
-    nativeBuildInputs = [ makeWrapper ];
-    buildInputs = [ python3 ];
-    installPhase = ''
-      mkdir "$out"
-      cp -r bin share "$out"
-      wrapProgram $out/bin/nix-pin \
-        --prefix PATH : "${
-          lib.makeBinPath [
-            nix
-            git
-          ]
-        }"
-    '';
-    passthru =
-      let
-        defaults = import "${self}/share/nix/defaults.nix";
-      in
-      {
-        api =
-          {
-            pinConfig ? defaults.pinConfig,
-          }:
-          let
-            impl = import "${self}/share/nix/api.nix" { inherit pkgs pinConfig; };
-          in
-          {
-            inherit (impl) augmentedPkgs pins callPackage;
-          };
-        updateScript = ''
-          #!${runtimeShell}
-          set -e
-          echo
-          cd ${toString ./.}
-          ${pkgs.nix-update-source}/bin/nix-update-source \
-            --prompt version \
-            --replace-attr version \
-            --set owner timbertson \
-            --set repo nix-pin \
-            --set type fetchFromGitHub \
-            --set rev 'version-{version}' \
-            --substitute rev 'version-''${{version}}' \
-            --modify-nix default.nix
-        '';
-      };
-    meta = with lib; {
-      homepage = "https://github.com/timbertson/nix-pin";
-      description = "nixpkgs development utility";
-      license = licenses.mit;
-      maintainers = [ maintainers.timbertson ];
-      platforms = platforms.all;
-      mainProgram = "nix-pin";
-    };
-  };
-in
-self
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15b7b79653f4..5db14169b48d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2271,8 +2271,6 @@ with pkgs;
 
   lexicon = with python3Packages; toPythonApplication dns-lexicon;
 
-  lief = callPackage ../development/libraries/lief { };
-
   # Less secure variant of lowdown for use inside Nix builds.
   lowdown-unsandboxed = lowdown.override {
     enableDarwinSandbox = false;
@@ -2426,8 +2424,6 @@ with pkgs;
     util-linux = util-linuxMinimal;
   };
 
-  sqlint = callPackage ../development/tools/sqlint { };
-
   apc-temp-fetch = with python3.pkgs; callPackage ../tools/networking/apc-temp-fetch { };
 
   asciidoc = callPackage ../tools/typesetting/asciidoc {
@@ -3366,8 +3362,6 @@ with pkgs;
     usePulseaudio = true;
   };
 
-  jazzy = callPackage ../development/tools/jazzy { };
-
   jc = with python3Packages; toPythonApplication jc;
 
   jello = with python3Packages; toPythonApplication jello;
@@ -4355,8 +4349,6 @@ with pkgs;
 
   stm32loader = with python3Packages; toPythonApplication stm32loader;
 
-  solanum = callPackage ../servers/irc/solanum { };
-
   solc-select = with python3Packages; toPythonApplication solc-select;
 
   splot = haskell.lib.compose.justStaticExecutables haskellPackages.splot;
@@ -4408,8 +4400,6 @@ with pkgs;
 
   systemdgenie = libsForQt5.callPackage ../applications/system/systemdgenie { };
 
-  t = callPackage ../tools/misc/t { };
-
   tartube = callPackage ../applications/video/tartube { };
 
   tartube-yt-dlp = callPackage ../applications/video/tartube {
@@ -7226,14 +7216,6 @@ with pkgs;
 
   gdbgui = python3Packages.callPackage ../development/tools/misc/gdbgui { };
 
-  pmd = callPackage ../development/tools/analysis/pmd {
-    openjdk = openjdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
-  };
-
-  jdepend = callPackage ../development/tools/analysis/jdepend {
-    jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
-  };
-
   flex_2_5_35 = callPackage ../development/tools/parsing/flex/2.5.35.nix { };
   flex = callPackage ../development/tools/parsing/flex { };
 
@@ -10662,8 +10644,6 @@ with pkgs;
     elixir = elixir_1_17.override { inherit erlang; };
   };
 
-  rake = callPackage ../development/tools/build-managers/rake { };
-
   rethinkdb = callPackage ../servers/nosql/rethinkdb {
     stdenv = clangStdenv;
     libtool = cctools;
@@ -10715,8 +10695,6 @@ with pkgs;
     # see also openssl, which has/had this same trick
   };
 
-  sickgear = callPackage ../servers/sickbeard/sickgear.nix { };
-
   spacecookie = haskell.lib.compose.justStaticExecutables haskellPackages.spacecookie;
 
   inherit (callPackages ../servers/http/tomcat { })
@@ -10727,8 +10705,6 @@ with pkgs;
 
   tomcat = tomcat11;
 
-  torque = callPackage ../servers/computing/torque { };
-
   virtualenv = with python3Packages; toPythonApplication virtualenv;
 
   virtualenv-clone = with python3Packages; toPythonApplication virtualenv-clone;
@@ -11579,8 +11555,6 @@ with pkgs;
     protobuf = protobuf_21; # https://github.com/blueprint-freespeech/ricochet-refresh/issues/178
   };
 
-  roapi-http = callPackage ../servers/roapi/http.nix { };
-
   shaderc = callPackage ../development/compilers/shaderc {
     inherit (darwin) autoSignDarwinBinariesHook;
   };
@@ -12280,11 +12254,6 @@ with pkgs;
     };
   };
 
-  freemind = callPackage ../applications/misc/freemind {
-    jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
-    jre = jre8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
-  };
-
   inherit
     ({
       freeoffice = callPackage ../applications/office/softmaker/freeoffice.nix { };
@@ -14129,10 +14098,6 @@ with pkgs;
 
   webcamoid = qt6Packages.callPackage ../applications/video/webcamoid { };
 
-  webcord = callPackage ../by-name/we/webcord/package.nix { electron = electron_36; };
-
-  webcord-vencord = callPackage ../by-name/we/webcord-vencord/package.nix { electron = electron_36; };
-
   webmacs = libsForQt5.callPackage ../applications/networking/browsers/webmacs {
     stdenv = if stdenv.cc.isClang then gccStdenv else stdenv;
   };
@@ -15418,8 +15383,6 @@ with pkgs;
     stdenv = gccStdenv;
   };
 
-  cvc5 = callPackage ../applications/science/logic/cvc5 { };
-
   ekrhyper = callPackage ../applications/science/logic/ekrhyper {
     ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
   };
@@ -16007,8 +15970,6 @@ with pkgs;
 
   nix-linter = haskell.lib.compose.justStaticExecutables (haskellPackages.nix-linter);
 
-  nix-pin = callPackage ../tools/package-management/nix-pin { };
-
   nix-prefetch-github = with python3Packages; toPythonApplication nix-prefetch-github;
 
   inherit (callPackages ../tools/package-management/nix-prefetch-scripts { })
