From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] wip: fiduswriter: patch and use pyproject; add deps
Date: Fri, 19 Jun 2026 10:45:16 +0000
Message-ID: <533259.patch.d08fd9466dc6@nixpkgs.nixlore.dev>
In-Reply-To: <533259@nixpkgs.nixlore.dev>
References: <533259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533259/commits/d08fd9466dc635967bd94b2593f391abef5d8fd2
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fiduswriter/package.nix | 43 ++++++++++++++++++++++---
 1 file changed, 38 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/fiduswriter/package.nix b/pkgs/by-name/fi/fiduswriter/package.nix
index f746d3ced3bb..a20be5723b53 100644
--- a/pkgs/by-name/fi/fiduswriter/package.nix
+++ b/pkgs/by-name/fi/fiduswriter/package.nix
@@ -2,13 +2,12 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fiduswriter";
   version = "4.1.10";
-  format = "setuptools"; # TODO: switch to pyproject when setuptools>=82.0.1
+  pyproject = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -18,11 +17,41 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-NkFJehSgwYwYUZaznZW63KEXR1wTf+Hpa+8ZM71aZ84=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=82.0.1" "setuptools"
+  '';
+
   build-system = with python3Packages; [
     babel
     setuptools
   ];
 
+  dependencies = with python3Packages; [
+    bleach
+    channels
+    granian
+    servestatic
+    django_5
+    django-allauth
+    django-axes
+    # django-avatar
+    django-otp
+    pyotp
+    qrcode
+    # django-js-error-hook
+    # django-npm-mjs
+    # django-loginas
+    httpx
+    httpx-ws
+    pillow
+    python-magic
+    prosemirror
+    # prosemirror-rs
+    watchdog
+    autobahn
+  ];
+
   optional-dependencies = with python3Packages; {
     books = [
       fiduswriter-books
@@ -68,14 +97,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ];
   };
 
+  pythonRelaxDeps = [
+    "granian"
+    "pyotp"
+    "httpx-ws"
+  ];
+
   pythonImportsCheck = [
     "fiduswriter"
   ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
-    description = "Fidus Writer is an online collaborative editor for academics";
+    description = "Online collaborative editor for academics";
     homepage = "https://github.com/fiduswriter/fiduswriter";
     changelog = "https://github.com/fiduswriter/fiduswriter/releases/tag/${finalAttrs.src.tag}";
     mainProgram = "fiduswriter";
