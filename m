From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] wip: fiduswriter: django stuff
Date: Fri, 19 Jun 2026 10:45:23 +0000
Message-ID: <533259.patch.047bdb291c3c@nixpkgs.nixlore.dev>
In-Reply-To: <533259@nixpkgs.nixlore.dev>
References: <533259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533259/commits/047bdb291c3c8d08d34f61ea26ebf1c5bd76322e
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fiduswriter/package.nix | 33 +++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/pkgs/by-name/fi/fiduswriter/package.nix b/pkgs/by-name/fi/fiduswriter/package.nix
index b6474d099649..cf224ec89da8 100644
--- a/pkgs/by-name/fi/fiduswriter/package.nix
+++ b/pkgs/by-name/fi/fiduswriter/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  makeWrapper,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -22,6 +23,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail "setuptools>=82.0.1" "setuptools"
   '';
 
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
   build-system = with python3Packages; [
     babel
     setuptools
@@ -106,10 +111,38 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "pyotp"
   ];
 
+  preBuild = ''
+    python fiduswriter/manage.py collectstatic
+  '';
+
+  env.FIDUS_OUT_DIR = "${placeholder "out"}/${python3Packages.python.sitePackages}/fiduswriter";
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PYTHONPATH"
+    ":"
+    "${finalAttrs.passthru.pythonPath}:${finalAttrs.env.FIDUS_OUT_DIR}"
+  ];
+
+  postFixup = ''
+    mkdir -p $out/bin
+
+    makeWrapper ${lib.getExe python3Packages.gunicorn} $out/bin/gunicorn \
+      "''${makeWrapperArgs[@]}"
+
+    makeWrapper ${lib.getExe python3Packages.gunicorn} $out/bin/fiduswriter-start \
+      --add-flags '--bind ''${HOST_IP:-0.0.0.0}:''${HOST_PORT:-8000} fiduswriter.wsgi:application' \
+      "''${makeWrapperArgs[@]}"
+  '';
+
   pythonImportsCheck = [
     "fiduswriter"
   ];
 
+  passthru = {
+    pythonPath = python3Packages.makePythonPath finalAttrs.passthru.dependencies;
+  };
+
   meta = {
     description = "Online collaborative editor for academics";
     homepage = "https://github.com/fiduswriter/fiduswriter";
