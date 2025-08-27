From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visidata: migrate to by-name
Date: Wed, 27 Aug 2025 17:31:54 +0000
Message-ID: <437592.patch.34b9180a4d43@nixpkgs.nixlore.dev>
In-Reply-To: <437592@nixpkgs.nixlore.dev>
References: <437592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437592/commits/34b9180a4d43d694040ef6caa5d8c9a1b37b50c9
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/visidata/default.nix | 177 --------------------
 pkgs/by-name/vi/visidata/package.nix        | 144 ++++++++++++++++
 pkgs/top-level/all-packages.nix             |   2 -
 3 files changed, 144 insertions(+), 179 deletions(-)
 delete mode 100644 pkgs/applications/misc/visidata/default.nix
 create mode 100644 pkgs/by-name/vi/visidata/package.nix

diff --git a/pkgs/applications/misc/visidata/default.nix b/pkgs/applications/misc/visidata/default.nix
deleted file mode 100644
index 0abc8a4d6cc7..000000000000
--- a/pkgs/applications/misc/visidata/default.nix
+++ /dev/null
@@ -1,177 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  # python requirements
-  beautifulsoup4,
-  boto3,
-  faker,
-  fonttools,
-  h5py,
-  importlib-metadata,
-  lxml,
-  matplotlib,
-  numpy,
-  odfpy,
-  openpyxl,
-  pandas,
-  pdfminer-six,
-  praw,
-  psutil,
-  psycopg2,
-  pyarrow,
-  pyshp,
-  pypng,
-  msgpack,
-  brotli,
-  python-dateutil,
-  pyyaml,
-  requests,
-  seaborn,
-  setuptools,
-  sh,
-  tabulate,
-  urllib3,
-  vobject,
-  wcwidth,
-  xlrd,
-  xlwt,
-  zstandard,
-  zulip,
-  # other
-  gitMinimal,
-  withPcap ? true,
-  dpkt,
-  dnslib,
-  withXclip ? stdenv.hostPlatform.isLinux,
-  xclip,
-  testers,
-  visidata,
-}:
-buildPythonApplication rec {
-  pname = "visidata";
-  version = "3.2";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "saulpw";
-    repo = "visidata";
-    rev = "v${version}";
-    hash = "sha256-kOg9OypWNGStNYFctPIwzVa1CsZBySY2IpA3eDrS7eY=";
-  };
-
-  propagatedBuildInputs = [
-    # from visidata/requirements.txt
-    # packages not (yet) present in nixpkgs are commented
-    python-dateutil
-    pandas
-    requests
-    lxml
-    openpyxl
-    xlrd
-    xlwt
-    h5py
-    psycopg2
-    boto3
-    pyshp
-    #mapbox-vector-tile
-    pypng
-    #pyconll
-    msgpack
-    brotli
-    #fecfile
-    fonttools
-    #sas7bdat
-    #xport
-    #savReaderWriter
-    pyyaml
-    #namestand
-    #datapackage
-    pdfminer-six
-    #tabula
-    vobject
-    tabulate
-    wcwidth
-    zstandard
-    odfpy
-    urllib3
-    pyarrow
-    seaborn
-    matplotlib
-    sh
-    psutil
-    numpy
-
-    #requests_cache
-    beautifulsoup4
-
-    faker
-    praw
-    zulip
-    #pyairtable
-
-    setuptools
-    importlib-metadata
-  ]
-  ++ lib.optionals withPcap [
-    dpkt
-    dnslib
-  ]
-  ++ lib.optional withXclip xclip;
-
-  nativeCheckInputs = [
-    gitMinimal
-  ];
-
-  # check phase uses the output bin, which is not possible when cross-compiling
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-
-  checkPhase = ''
-    runHook preCheck
-
-    # disable some tests which require access to the network
-    rm -f tests/load-http.vd            # http
-    rm -f tests/graph-cursor-nosave.vd  # http
-    rm -f tests/messenger-nosave.vd     # dns
-
-    # tests to disable because we don't have a package to load such files
-    rm -f tests/load-conllu.vdj         # no 'pyconll'
-    rm -f tests/load-sav.vd             # no 'savReaderWriter'
-    rm -f tests/load-fec.vdj            # no 'fecfile'
-
-    # tests use git to compare outputs to references
-    git init -b "test-reference"
-    git config user.name "nobody"
-    git config user.email "no@where"
-    git add .
-    git commit -m "test reference"
-
-    substituteInPlace dev/test.sh --replace "bin/vd" "$out/bin/vd"
-    bash dev/test.sh
-    runHook postCheck
-  '';
-  postInstall = ''
-    python dev/zsh-completion.py
-    install -Dm644 _visidata -t $out/share/zsh/site-functions
-  '';
-
-  pythonImportsCheck = [ "visidata" ];
-
-  passthru.tests.version = testers.testVersion {
-    package = visidata;
-    version = "v${version}";
-  };
-
-  meta = {
-    description = "Interactive terminal multitool for tabular data";
-    mainProgram = "visidata";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [
-      raskin
-      markus1189
-    ];
-    homepage = "https://visidata.org/";
-    changelog = "https://github.com/saulpw/visidata/blob/v${version}/CHANGELOG.md";
-  };
-}
diff --git a/pkgs/by-name/vi/visidata/package.nix b/pkgs/by-name/vi/visidata/package.nix
new file mode 100644
index 000000000000..ef923e097cd0
--- /dev/null
+++ b/pkgs/by-name/vi/visidata/package.nix
@@ -0,0 +1,144 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  # other
+  gitMinimal,
+  withPcap ? true,
+  withXclip ? stdenv.hostPlatform.isLinux,
+  xclip,
+  testers,
+  visidata,
+  stdenv,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "visidata";
+  version = "3.2";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "saulpw";
+    repo = "visidata";
+    rev = "v${version}";
+    hash = "sha256-kOg9OypWNGStNYFctPIwzVa1CsZBySY2IpA3eDrS7eY=";
+  };
+
+  propagatedBuildInputs =
+    with python3Packages;
+    [
+      # from visidata/requirements.txt
+      # packages not (yet) present in nixpkgs are commented
+      python-dateutil
+      pandas
+      requests
+      lxml
+      openpyxl
+      xlrd
+      xlwt
+      h5py
+      psycopg2
+      boto3
+      pyshp
+      #mapbox-vector-tile
+      pypng
+      #pyconll
+      msgpack
+      brotli
+      #fecfile
+      fonttools
+      #sas7bdat
+      #xport
+      #savReaderWriter
+      pyyaml
+      #namestand
+      #datapackage
+      pdfminer-six
+      #tabula
+      vobject
+      tabulate
+      wcwidth
+      zstandard
+      odfpy
+      urllib3
+      pyarrow
+      seaborn
+      matplotlib
+      sh
+      psutil
+      numpy
+
+      #requests_cache
+      beautifulsoup4
+
+      faker
+      praw
+      zulip
+      #pyairtable
+
+      setuptools
+      importlib-metadata
+    ]
+    ++ lib.optionals withPcap (
+      with python3Packages;
+      [
+        dpkt
+        dnslib
+      ]
+    )
+    ++ lib.optional withXclip xclip;
+
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
+  # check phase uses the output bin, which is not possible when cross-compiling
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  checkPhase = ''
+    runHook preCheck
+
+    # disable some tests which require access to the network
+    rm -f tests/load-http.vd            # http
+    rm -f tests/graph-cursor-nosave.vd  # http
+    rm -f tests/messenger-nosave.vd     # dns
+
+    # tests to disable because we don't have a package to load such files
+    rm -f tests/load-conllu.vdj         # no 'pyconll'
+    rm -f tests/load-sav.vd             # no 'savReaderWriter'
+    rm -f tests/load-fec.vdj            # no 'fecfile'
+
+    # tests use git to compare outputs to references
+    git init -b "test-reference"
+    git config user.name "nobody"
+    git config user.email "no@where"
+    git add .
+    git commit -m "test reference"
+
+    substituteInPlace dev/test.sh --replace "bin/vd" "$out/bin/vd"
+    bash dev/test.sh
+    runHook postCheck
+  '';
+  postInstall = ''
+    python dev/zsh-completion.py
+    install -Dm644 _visidata -t $out/share/zsh/site-functions
+  '';
+
+  pythonImportsCheck = [ "visidata" ];
+
+  passthru.tests.version = testers.testVersion {
+    package = visidata;
+    version = "v${version}";
+  };
+
+  meta = {
+    description = "Interactive terminal multitool for tabular data";
+    mainProgram = "visidata";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      raskin
+      markus1189
+    ];
+    homepage = "https://visidata.org/";
+    changelog = "https://github.com/saulpw/visidata/blob/v${version}/CHANGELOG.md";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 780faa072ac8..68ee3210537b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4383,8 +4383,6 @@ with pkgs;
 
   vimwiki-markdown = python3Packages.callPackage ../tools/misc/vimwiki-markdown { };
 
-  visidata = python3Packages.callPackage ../applications/misc/visidata { };
-
   vkbasalt = callPackage ../tools/graphics/vkbasalt {
     vkbasalt32 = pkgsi686Linux.vkbasalt;
   };
