From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qlue-ui: init at 0-unstable-2026-11-07
Date: Thu, 19 Nov 2026 10:23:55 +0000
Message-ID: <590325.patch.955fbde5197c@nixpkgs.nixlore.dev>
In-Reply-To: <590325@nixpkgs.nixlore.dev>
References: <590325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590325/commits/955fbde5197c7b37e95e511a6d16a6c6cb897afc
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ql/qlue-ui/frontend.nix | 44 +++++++++++++++++
 pkgs/by-name/ql/qlue-ui/package.nix  | 70 ++++++++++++++++++++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 pkgs/by-name/ql/qlue-ui/frontend.nix
 create mode 100644 pkgs/by-name/ql/qlue-ui/package.nix

diff --git a/pkgs/by-name/ql/qlue-ui/frontend.nix b/pkgs/by-name/ql/qlue-ui/frontend.nix
new file mode 100644
index 000000000000..9eaf68b26ff1
--- /dev/null
+++ b/pkgs/by-name/ql/qlue-ui/frontend.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "qlue-ui-frontend";
+  version = "0-unstable-2026-11-07";
+
+  src = fetchFromGitHub {
+    owner = "qlever-dev";
+    repo = "qlue-ui";
+    rev = "0cf882c7de7d4a5b0a567e5cbcc7e3ab85a8bc1d";
+    hash = "sha256-3r3pmmo8nfGmVlTRFT8fOwDkjd/rkW7xCxhQocBqdzw=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/frontend";
+
+  npmDepsHash = "sha256-V6yyVbF2xrUWGP6XMNQGN5iBcKTAGfV0s9fBoe8dB1w=";
+
+  __structuredAttrs = true;
+
+  env.VITE_GIT_COMMIT = builtins.substring 0 7 finalAttrs.src.rev;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r dist/* $out/
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Frontend for QLUE UI";
+    homepage = "https://github.com/qlever-dev/qlue-ui";
+    license = lib.licenses.asl20;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/by-name/ql/qlue-ui/package.nix b/pkgs/by-name/ql/qlue-ui/package.nix
new file mode 100644
index 000000000000..3043e542a492
--- /dev/null
+++ b/pkgs/by-name/ql/qlue-ui/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  callPackage,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "qlue-ui";
+  version = "0-unstable-2026-11-07";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "qlever-dev";
+    repo = "qlue-ui";
+    rev = "0cf882c7de7d4a5b0a567e5cbcc7e3ab85a8bc1d";
+    hash = "sha256-3r3pmmo8nfGmVlTRFT8fOwDkjd/rkW7xCxhQocBqdzw=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/backend";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '[standard]' ""
+  '';
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    fastapi
+    pydantic
+    pyyaml
+    uvicorn
+    watchdog
+  ];
+
+  pythonRelaxDeps = true;
+
+  postInstall = ''
+    makeWrapper ${python3Packages.uvicorn}/bin/uvicorn $out/bin/qlue-ui \
+      --prefix PYTHONPATH : "$out/${python3Packages.python.sitePackages}:$PYTHONPATH" \
+      --set-default FRONTEND_DIR "${finalAttrs.passthru.frontend}" \
+      --add-flags "api.main:app"
+  '';
+
+  pythonImportsCheck = [
+    "api"
+  ];
+
+  passthru = {
+    frontend = callPackage ./frontend.nix { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version=branch"
+        "--subpackage=frontend"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Web-based query UI and SPARQL editor for QLever";
+    homepage = "https://github.com/qlever-dev/qlue-ui";
+    license = lib.licenses.asl20;
+    mainProgram = "qlue-ui";
+    teams = with lib.teams; [ ngi ];
+  };
+})
