From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] wip: fiduswriter: init js files compilation
Date: Fri, 19 Jun 2026 10:45:26 +0000
Message-ID: <533259.patch.c945b6c940f2@nixpkgs.nixlore.dev>
In-Reply-To: <533259@nixpkgs.nixlore.dev>
References: <533259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533259/commits/c945b6c940f2c6e59428aced406fb50f8736be0d
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fiduswriter/package.nix | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fiduswriter/package.nix b/pkgs/by-name/fi/fiduswriter/package.nix
index 347e4a39efc0..7cd3f7d00d20 100644
--- a/pkgs/by-name/fi/fiduswriter/package.nix
+++ b/pkgs/by-name/fi/fiduswriter/package.nix
@@ -2,6 +2,11 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  gettext,
+  nodejs,
+  pnpmConfigHook,
+  pnpm_11,
+  fetchPnpmDeps,
   makeWrapper,
 }:
 
@@ -18,13 +23,24 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-NkFJehSgwYwYUZaznZW63KEXR1wTf+Hpa+8ZM71aZ84=";
   };
 
+  # pnpmDeps = fetchPnpmDeps {
+  #   inherit (finalAttrs) pname version src;
+  #   pnpm = pnpm_11;
+  #   fetcherVersion = 4;
+  #   hash = "";
+  # };
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "setuptools>=82.0.1" "setuptools"
   '';
 
   nativeBuildInputs = [
+    gettext
     makeWrapper
+    nodejs
+    # pnpmConfigHook
+    # pnpm_11
   ];
 
   build-system = with python3Packages; [
@@ -112,7 +128,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   preBuild = ''
-    python fiduswriter/manage.py collectstatic
+    pushd fiduswriter || true
+    cp configuration-default.py configuration.py
+    python manage.py setup # migrations, npm install, transpilation
+    python manage.py collectstatic
+    popd
   '';
 
   env.FIDUS_OUT_DIR = "${placeholder "out"}/${python3Packages.python.sitePackages}";
