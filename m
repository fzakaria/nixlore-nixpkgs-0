From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] searxng: use buildPythonPackage directly, switch to finalAttrs pattern
Date: Tue, 06 Oct 2026 14:00:40 +0000
Message-ID: <570891.patch.011caca4c8db@nixpkgs.nixlore.dev>
In-Reply-To: <570891@nixpkgs.nixlore.dev>
References: <570891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570891/commits/011caca4c8db1c59dffe6fd936045fea8045147c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 159 ++++++++++++++--------------
 1 file changed, 82 insertions(+), 77 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 55fc44745e82..0372eff44fef 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -10,93 +10,98 @@ let
     packageOverrides = final: prev: { };
   };
 in
-python.pkgs.toPythonModule (
-  python.pkgs.buildPythonApplication rec {
-    pname = "searxng";
-    version = "0-unstable-2026-10-02";
-    pyproject = true;
+python.pkgs.buildPythonPackage (finalAttrs: {
+  pname = "searxng";
+  version = "0-unstable-2026-10-02";
+  pyproject = true;
 
-    src = fetchFromGitHub {
-      owner = "searxng";
-      repo = "searxng";
-      rev = "19ffbcd30686e4008392e93de164200510dfb9d8";
-      hash = "sha256-iYItwi8cZvJLpnNW3VXQtTNwZMe3DKtAYe4F/VFbjhw=";
-    };
+  src = fetchFromGitHub {
+    owner = "searxng";
+    repo = "searxng";
+    rev = "19ffbcd30686e4008392e93de164200510dfb9d8";
+    hash = "sha256-iYItwi8cZvJLpnNW3VXQtTNwZMe3DKtAYe4F/VFbjhw=";
+  };
 
-    nativeBuildInputs = with python.pkgs; [ pythonRelaxDepsHook ];
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace-fail "==" ">="
+  '';
 
-    pythonRelaxDeps = true;
+  nativeBuildInputs = with python.pkgs; [ pythonRelaxDepsHook ];
 
-    preBuild =
-      let
-        versionString = lib.concatStringsSep "." (
-          map (lib.removePrefix "0") (builtins.tail (lib.splitString "-" (lib.removePrefix "0-" version)))
-        );
-        commitAbbrev = builtins.substring 0 8 src.rev;
-      in
-      ''
-        export SEARX_DEBUG="true";
+  pythonRelaxDeps = true;
 
-        cat > searx/version_frozen.py <<EOF
-        VERSION_STRING="${versionString}+${commitAbbrev}"
-        VERSION_TAG="${versionString}+${commitAbbrev}"
-        DOCKER_TAG="${versionString}-${commitAbbrev}"
-        GIT_URL="https://github.com/searxng/searxng"
-        GIT_BRANCH="master"
-        EOF
-      '';
+  preBuild =
+    let
+      versionString = lib.concatStringsSep "." (
+        map (lib.removePrefix "0") (
+          builtins.tail (lib.splitString "-" (lib.removePrefix "0-" finalAttrs.version))
+        )
+      );
+      commitAbbrev = builtins.substring 0 8 finalAttrs.src.rev;
+    in
+    ''
+      export SEARX_DEBUG="true";
 
-    build-system = with python.pkgs; [ setuptools ];
+      cat > searx/version_frozen.py <<EOF
+      VERSION_STRING="${versionString}+${commitAbbrev}"
+      VERSION_TAG="${versionString}+${commitAbbrev}"
+      DOCKER_TAG="${versionString}-${commitAbbrev}"
+      GIT_URL="https://github.com/searxng/searxng"
+      GIT_BRANCH="master"
+      EOF
+    '';
 
-    dependencies = with python.pkgs; [
-      babel
-      certifi
-      cloudscraper
-      curl-cffi
-      flask
-      flask-babel
-      isodate
-      jinja2
-      lxml
-      markdown-it-py
-      msgspec
-      pygments
-      python-dateutil
-      pyyaml
-      typer
-      typing-extensions
-      valkey
-      whitenoise
-    ];
+  build-system = with python.pkgs; [ setuptools ];
 
-    # tests try to connect to network
-    doCheck = false;
+  dependencies = with python.pkgs; [
+    babel
+    certifi
+    cloudscraper
+    curl-cffi
+    flask
+    flask-babel
+    isodate
+    jinja2
+    lxml
+    markdown-it-py
+    msgspec
+    pygments
+    python-dateutil
+    pyyaml
+    typer
+    typing-extensions
+    valkey
+    whitenoise
+  ];
 
-    postInstall = ''
-      # Create a symlink for easier access to static data
-      mkdir -p $out/share
-      ln -s ../${python.sitePackages}/searx/static $out/share/
+  # tests try to connect to network
+  doCheck = false;
 
-      # copy config schema for the limiter
-      cp searx/limiter.toml $out/${python.sitePackages}/searx/limiter.toml
-    '';
+  postInstall = ''
+    # Create a symlink for easier access to static data
+    mkdir -p $out/share
+    ln -s ../${python.sitePackages}/searx/static $out/share/
 
-    passthru = {
-      tests = {
-        searxng = nixosTests.searx;
-      };
-      updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-    };
+    # copy config schema for the limiter
+    cp searx/limiter.toml $out/${python.sitePackages}/searx/limiter.toml
+  '';
 
-    meta = {
-      homepage = "https://github.com/searxng/searxng";
-      description = "Fork of Searx, a privacy-respecting, hackable metasearch engine";
-      license = lib.licenses.agpl3Plus;
-      mainProgram = "searxng-run";
-      maintainers = with lib.maintainers; [
-        SuperSandro2000
-        _999eagle
-      ];
+  passthru = {
+    tests = {
+      searxng = nixosTests.searx;
     };
-  }
-)
+    updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+  };
+
+  meta = {
+    homepage = "https://github.com/searxng/searxng";
+    description = "Fork of Searx, a privacy-respecting, hackable metasearch engine";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "searxng-run";
+    maintainers = with lib.maintainers; [
+      SuperSandro2000
+      _999eagle
+    ];
+  };
+})
