From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlever-ui: init at 0-unstable-2026-04-26
Date: Thu, 19 Nov 2026 10:19:29 +0000
Message-ID: <590322.patch.8eccac7a1d1d@nixpkgs.nixlore.dev>
In-Reply-To: <590322@nixpkgs.nixlore.dev>
References: <590322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590322/commits/8eccac7a1d1da71d70238c1550b8a8dc19880520
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: eljamm <fedi.jamoussi@protonmail.ch>
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ql/qlever-ui/frontend.nix | 35 +++++++++++
 pkgs/by-name/ql/qlever-ui/package.nix  | 86 ++++++++++++++++++++++++++
 2 files changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/ql/qlever-ui/frontend.nix
 create mode 100644 pkgs/by-name/ql/qlever-ui/package.nix

diff --git a/pkgs/by-name/ql/qlever-ui/frontend.nix b/pkgs/by-name/ql/qlever-ui/frontend.nix
new file mode 100644
index 000000000000..e01db7b01a16
--- /dev/null
+++ b/pkgs/by-name/ql/qlever-ui/frontend.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "qlever-ui-frontend";
+  version = "0-unstable-2026-04-26";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "qlever-dev";
+    repo = "qlever-ui";
+    rev = "ae139a1cd5ebd704e0eb273c8ca57b8a689184e7";
+    hash = "sha256-DIlmSaRdOJXDj3HvAxnSzmEr6595x9Avcg0jWH9fUuU=";
+  };
+
+  npmDepsHash = "sha256-Zq7+HLPO+lVYJflz7SK1rTgQtNSgbx2mZ7wFd6McBCo=";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r ./backend/static/wasm/* $out/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Frontend for QLever UI";
+    homepage = "https://github.com/qlever-dev/qlever-ui";
+    license = lib.licenses.asl20;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/by-name/ql/qlever-ui/package.nix b/pkgs/by-name/ql/qlever-ui/package.nix
new file mode 100644
index 000000000000..71bbf896ab01
--- /dev/null
+++ b/pkgs/by-name/ql/qlever-ui/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  callPackage,
+  qlever-ui-frontend ? callPackage ./frontend.nix { },
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "qlever-ui";
+  version = "0-unstable-2026-04-26";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "qlever-dev";
+    repo = "qlever-ui";
+    rev = "ae139a1cd5ebd704e0eb273c8ca57b8a689184e7";
+    hash = "sha256-DIlmSaRdOJXDj3HvAxnSzmEr6595x9Avcg0jWH9fUuU=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    django
+    django-environ
+    django-import-export
+    djangorestframework
+    gunicorn
+    markdown
+    pyyaml
+    requests
+    whitenoise
+  ];
+
+  pythonRelaxDeps = [
+    "django"
+    "django-environ"
+    "gunicorn"
+    "requests"
+    "whitenoise"
+  ];
+
+  preBuild = ''
+    cp -r ${qlever-ui-frontend}/. ./backend/static/wasm/
+  '';
+
+  postInstall = ''
+    makeWrapper ${python3Packages.gunicorn}/bin/gunicorn \
+      $out/bin/qlever-ui \
+      --add-flags "qlever.wsgi:application" \
+      --add-flags "--limit-request-line 10000" \
+      --prefix PYTHONPATH : "$PYTHONPATH"
+
+    cp -r $PWD $out/opt
+
+    makeWrapper $out/opt/manage.py \
+      $out/bin/qlever-ui-manage \
+      --set DJANGO_SETTINGS_MODULE qlever.settings \
+      --prefix PYTHONPATH : "$PYTHONPATH"
+  '';
+
+  pythonImportsCheck = [
+    "qlever"
+  ];
+
+  passthru = {
+    frontend = qlever-ui-frontend;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version=branch"
+        "--subpackage=frontend"
+      ];
+    };
+  };
+
+  meta = {
+    description = "User interface for QLever";
+    homepage = "https://github.com/qlever-dev/qlever-ui";
+    mainProgram = "qlever-ui";
+    license = lib.licenses.asl20;
+    teams = with lib.teams; [ ngi ];
+  };
+})
