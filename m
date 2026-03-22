From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] elasticsearch7: migrate to by-name
Date: Sun, 22 Mar 2026 14:16:03 +0000
Message-ID: <502221.patch.ebaf176b1db4@nixpkgs.nixlore.dev>
In-Reply-To: <502221@nixpkgs.nixlore.dev>
References: <502221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502221/commits/ebaf176b1db4077498b95acf4bc51b36ed7537e4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../el/elasticsearch7/es-home-6.x.patch       | 26 +++++
 pkgs/by-name/el/elasticsearch7/package.nix    | 99 +++++++++++++++++++
 pkgs/servers/search/elasticsearch/7.x.nix     | 98 ------------------
 .../search/elasticsearch/es-home-6.x.patch    | 26 -----
 pkgs/top-level/all-packages.nix               |  4 -
 5 files changed, 125 insertions(+), 128 deletions(-)
 create mode 100644 pkgs/by-name/el/elasticsearch7/es-home-6.x.patch
 create mode 100644 pkgs/by-name/el/elasticsearch7/package.nix
 delete mode 100644 pkgs/servers/search/elasticsearch/7.x.nix
 delete mode 100644 pkgs/servers/search/elasticsearch/es-home-6.x.patch

diff --git a/pkgs/by-name/el/elasticsearch7/es-home-6.x.patch b/pkgs/by-name/el/elasticsearch7/es-home-6.x.patch
new file mode 100644
index 000000000000..aba8d396a69c
--- /dev/null
+++ b/pkgs/by-name/el/elasticsearch7/es-home-6.x.patch
@@ -0,0 +1,26 @@
+diff -Naur a/bin/elasticsearch-env b/bin/elasticsearch-env
+--- a/bin/elasticsearch-env	2017-12-12 13:31:51.000000000 +0100
++++ b/bin/elasticsearch-env	2017-12-18 19:51:12.282809695 +0100
+@@ -19,18 +19,10 @@
+   fi
+ done
+ 
+-# determine Elasticsearch home; to do this, we strip from the path until we find
+-# bin, and then strip bin (there is an assumption here that there is no nested
+-# directory under bin also named bin)
+-ES_HOME=`dirname "$SCRIPT"`
+-
+-# now make ES_HOME absolute
+-ES_HOME=`cd "$ES_HOME"; pwd`
+-
+-while [ "`basename "$ES_HOME"`" != "bin" ]; do
+-  ES_HOME=`dirname "$ES_HOME"`
+-done
+-ES_HOME=`dirname "$ES_HOME"`
++if [ -z "$ES_HOME" ]; then
++    echo "You must set the ES_HOME var" >&2
++    exit 1
++fi
+ 
+ # now set the classpath
+ ES_CLASSPATH="$ES_HOME/lib/*"
diff --git a/pkgs/by-name/el/elasticsearch7/package.nix b/pkgs/by-name/el/elasticsearch7/package.nix
new file mode 100644
index 000000000000..3cf259916fad
--- /dev/null
+++ b/pkgs/by-name/el/elasticsearch7/package.nix
@@ -0,0 +1,99 @@
+{
+  elk7Version,
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  jre_headless,
+  util-linuxMinimal,
+  gnugrep,
+  coreutils,
+  autoPatchelfHook,
+  zlib,
+}:
+
+let
+  info = lib.splitString "-" stdenv.hostPlatform.system;
+  arch = lib.elemAt info 0;
+  plat = lib.elemAt info 1;
+  hashes = {
+    x86_64-linux = "sha512-xlbdx/fFQxilECdDiN80U+s+huBowo9Qf5tDIYwZ1z9gUCriNL0rMNDkvzUDL73BEI3WMFMqHdbi3cn7b5l9gA==";
+    x86_64-darwin = "sha512-hiTSp7lO/x6tBYiUgKglce39k/oxT4hUlTAoC50pYFiqANALAN+2E0HtZdvsMmrOn4aGLxh+SKVglMHfrGxr+g==";
+    aarch64-linux = "sha512-MPrDfBMcwNCgWW8dpOeAtlz9Odfk/0z8i+Rn08hTp35kU849KdPQLTmexlvnf/jVwqfwzN2xWJtNF0sQO26pUA==";
+    aarch64-darwin = "sha512-uq5VVwvbOX4Rv32iLFw+RalFPBxQqA+1hBjFw3svzOaD1caOOrGHD4lJVHFxsFw0xl//AZuSG7S3r7Eh9AmWvQ==";
+  };
+  util-linux = util-linuxMinimal;
+in
+stdenv.mkDerivation rec {
+  pname = "elasticsearch";
+  version = elk7Version;
+
+  src = fetchurl {
+    url = "https://artifacts.elastic.co/downloads/elasticsearch/${pname}-${version}-${plat}-${arch}.tar.gz";
+    hash = hashes.${stdenv.hostPlatform.system} or (throw "Unknown architecture");
+  };
+
+  patches = [ ./es-home-6.x.patch ];
+
+  postPatch = ''
+    substituteInPlace bin/elasticsearch-env --replace \
+      "ES_CLASSPATH=\"\$ES_HOME/lib/*\"" \
+      "ES_CLASSPATH=\"$out/lib/*\""
+
+    substituteInPlace bin/elasticsearch-cli --replace \
+      "ES_CLASSPATH=\"\$ES_CLASSPATH:\$ES_HOME/\$additional_classpath_directory/*\"" \
+      "ES_CLASSPATH=\"\$ES_CLASSPATH:$out/\$additional_classpath_directory/*\""
+  '';
+
+  nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) autoPatchelfHook;
+
+  buildInputs = [
+    jre_headless
+    util-linux
+    zlib
+  ];
+
+  runtimeDependencies = [ zlib ];
+
+  installPhase = ''
+    mkdir -p $out
+    cp -R bin config lib modules plugins $out
+
+    chmod +x $out/bin/*
+
+    substituteInPlace $out/bin/elasticsearch \
+      --replace 'bin/elasticsearch-keystore' "$out/bin/elasticsearch-keystore"
+
+    wrapProgram $out/bin/elasticsearch \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          util-linux
+          coreutils
+          gnugrep
+        ]
+      }" \
+      --set JAVA_HOME "${jre_headless}"
+
+    wrapProgram $out/bin/elasticsearch-plugin --set JAVA_HOME "${jre_headless}"
+  '';
+
+  passthru = {
+    enableUnfree = true;
+  };
+
+  meta = {
+    description = "Open Source, Distributed, RESTful Search Engine";
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    license = lib.licenses.elastic20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      basvandijk
+    ];
+  };
+}
diff --git a/pkgs/servers/search/elasticsearch/7.x.nix b/pkgs/servers/search/elasticsearch/7.x.nix
deleted file mode 100644
index 15c00f4e8794..000000000000
--- a/pkgs/servers/search/elasticsearch/7.x.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  elk7Version,
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  jre_headless,
-  util-linux,
-  gnugrep,
-  coreutils,
-  autoPatchelfHook,
-  zlib,
-}:
-
-let
-  info = lib.splitString "-" stdenv.hostPlatform.system;
-  arch = lib.elemAt info 0;
-  plat = lib.elemAt info 1;
-  hashes = {
-    x86_64-linux = "sha512-xlbdx/fFQxilECdDiN80U+s+huBowo9Qf5tDIYwZ1z9gUCriNL0rMNDkvzUDL73BEI3WMFMqHdbi3cn7b5l9gA==";
-    x86_64-darwin = "sha512-hiTSp7lO/x6tBYiUgKglce39k/oxT4hUlTAoC50pYFiqANALAN+2E0HtZdvsMmrOn4aGLxh+SKVglMHfrGxr+g==";
-    aarch64-linux = "sha512-MPrDfBMcwNCgWW8dpOeAtlz9Odfk/0z8i+Rn08hTp35kU849KdPQLTmexlvnf/jVwqfwzN2xWJtNF0sQO26pUA==";
-    aarch64-darwin = "sha512-uq5VVwvbOX4Rv32iLFw+RalFPBxQqA+1hBjFw3svzOaD1caOOrGHD4lJVHFxsFw0xl//AZuSG7S3r7Eh9AmWvQ==";
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "elasticsearch";
-  version = elk7Version;
-
-  src = fetchurl {
-    url = "https://artifacts.elastic.co/downloads/elasticsearch/${pname}-${version}-${plat}-${arch}.tar.gz";
-    hash = hashes.${stdenv.hostPlatform.system} or (throw "Unknown architecture");
-  };
-
-  patches = [ ./es-home-6.x.patch ];
-
-  postPatch = ''
-    substituteInPlace bin/elasticsearch-env --replace \
-      "ES_CLASSPATH=\"\$ES_HOME/lib/*\"" \
-      "ES_CLASSPATH=\"$out/lib/*\""
-
-    substituteInPlace bin/elasticsearch-cli --replace \
-      "ES_CLASSPATH=\"\$ES_CLASSPATH:\$ES_HOME/\$additional_classpath_directory/*\"" \
-      "ES_CLASSPATH=\"\$ES_CLASSPATH:$out/\$additional_classpath_directory/*\""
-  '';
-
-  nativeBuildInputs = [
-    makeWrapper
-  ]
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin) autoPatchelfHook;
-
-  buildInputs = [
-    jre_headless
-    util-linux
-    zlib
-  ];
-
-  runtimeDependencies = [ zlib ];
-
-  installPhase = ''
-    mkdir -p $out
-    cp -R bin config lib modules plugins $out
-
-    chmod +x $out/bin/*
-
-    substituteInPlace $out/bin/elasticsearch \
-      --replace 'bin/elasticsearch-keystore' "$out/bin/elasticsearch-keystore"
-
-    wrapProgram $out/bin/elasticsearch \
-      --prefix PATH : "${
-        lib.makeBinPath [
-          util-linux
-          coreutils
-          gnugrep
-        ]
-      }" \
-      --set JAVA_HOME "${jre_headless}"
-
-    wrapProgram $out/bin/elasticsearch-plugin --set JAVA_HOME "${jre_headless}"
-  '';
-
-  passthru = {
-    enableUnfree = true;
-  };
-
-  meta = {
-    description = "Open Source, Distributed, RESTful Search Engine";
-    sourceProvenance = with lib.sourceTypes; [
-      binaryBytecode
-      binaryNativeCode
-    ];
-    license = lib.licenses.elastic20;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      basvandijk
-    ];
-  };
-}
diff --git a/pkgs/servers/search/elasticsearch/es-home-6.x.patch b/pkgs/servers/search/elasticsearch/es-home-6.x.patch
deleted file mode 100644
index aba8d396a69c..000000000000
--- a/pkgs/servers/search/elasticsearch/es-home-6.x.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff -Naur a/bin/elasticsearch-env b/bin/elasticsearch-env
---- a/bin/elasticsearch-env	2017-12-12 13:31:51.000000000 +0100
-+++ b/bin/elasticsearch-env	2017-12-18 19:51:12.282809695 +0100
-@@ -19,18 +19,10 @@
-   fi
- done
- 
--# determine Elasticsearch home; to do this, we strip from the path until we find
--# bin, and then strip bin (there is an assumption here that there is no nested
--# directory under bin also named bin)
--ES_HOME=`dirname "$SCRIPT"`
--
--# now make ES_HOME absolute
--ES_HOME=`cd "$ES_HOME"; pwd`
--
--while [ "`basename "$ES_HOME"`" != "bin" ]; do
--  ES_HOME=`dirname "$ES_HOME"`
--done
--ES_HOME=`dirname "$ES_HOME"`
-+if [ -z "$ES_HOME" ]; then
-+    echo "You must set the ES_HOME var" >&2
-+    exit 1
-+fi
- 
- # now set the classpath
- ES_CLASSPATH="$ES_HOME/lib/*"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5046a7f2fea..018eacda45c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2264,10 +2264,6 @@ with pkgs;
   # When updating make sure to update all plugins or they will break!
   elk7Version = "7.17.27";
 
-  elasticsearch7 = callPackage ../servers/search/elasticsearch/7.x.nix {
-    util-linux = util-linuxMinimal;
-    jre_headless = jdk11_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
-  };
   elasticsearch = elasticsearch7;
 
   elasticsearchPlugins = recurseIntoAttrs (
