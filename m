From: "Thomas FitzGerald" <tomrfitz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] anki: add darwin-only python dependencies
Date: Sun, 15 Mar 2026 04:52:33 +0000
Message-ID: <499992.patch.74db14771556@nixpkgs.nixlore.dev>
In-Reply-To: <499992@nixpkgs.nixlore.dev>
References: <499992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499992/commits/74db1477155674a4c3e18de28628f24eba310ebf
X-GitHub-Login: tomrfitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wire newly added anki-audio and anki-mac-helper from python3Packages into
pythonDeps
---
 pkgs/by-name/an/anki/package.nix | 108 ++++++++++++++++---------------
 1 file changed, 57 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index 51862b6b25cb..411420b558a0 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -43,57 +43,63 @@ let
   srcHash = "sha256-0hLTQR7f7s58DUgAZbDeREMee6VrqAKHyhS1Hs/Em1A=";
   cargoHash = "sha256-qcB+r9VzBz6ACZaXPL26MOxxtb/h2OIuxyc54vUgfPM=";
   yarnHash = "sha256-EmKeHORr/+qsDzAwtearMi7qodcCgjeAQcy+79HL7Vg=";
-  pythonDeps = with python3Packages; [
-    # anki (pylib) runtime deps
-    decorator
-    distro
-    markdown
-    orjson
-    protobuf
-    requests
-    typing-extensions
-
-    # aqt runtime deps
-    beautifulsoup4
-    flask
-    flask-cors
-    jsonschema
-    pip-system-certs
-    pyqt6
-    pyqt6-sip
-    pyqt6-webengine
-    send2trash
-    waitress
-
-    # build-system deps (needed by uv for editable installs)
-    editables
-    hatchling
-    pathspec
-    pluggy
-    setuptools
-    trove-classifiers
-
-    # transitive deps
-    attrs
-    blinker
-    certifi
-    charset-normalizer
-    click
-    idna
-    itsdangerous
-    jinja2
-    jsonschema-specifications
-    markupsafe
-    packaging
-    pip
-    pysocks
-    referencing
-    rpds-py
-    soupsieve
-    urllib3
-    werkzeug
-    wrapt
-  ];
+  pythonDeps =
+    with python3Packages;
+    [
+      # anki (pylib) runtime deps
+      decorator
+      distro
+      markdown
+      orjson
+      protobuf
+      requests
+      typing-extensions
+
+      # aqt runtime deps
+      beautifulsoup4
+      flask
+      flask-cors
+      jsonschema
+      pip-system-certs
+      pyqt6
+      pyqt6-sip
+      pyqt6-webengine
+      send2trash
+      waitress
+
+      # build-system deps (needed by uv for editable installs)
+      editables
+      hatchling
+      pathspec
+      pluggy
+      setuptools
+      trove-classifiers
+
+      # transitive deps
+      attrs
+      blinker
+      certifi
+      charset-normalizer
+      click
+      idna
+      itsdangerous
+      jinja2
+      jsonschema-specifications
+      markupsafe
+      packaging
+      pip
+      pysocks
+      referencing
+      rpds-py
+      soupsieve
+      urllib3
+      werkzeug
+      wrapt
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      anki-audio
+      anki-mac-helper
+    ];
 
   src = fetchFromGitHub {
     owner = "ankitects";
