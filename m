From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] professor: 2.4.2 -> 2.5.8
Date: Fri, 08 May 2026 11:16:04 +0000
Message-ID: <518030.patch.afae762f6913@nixpkgs.nixlore.dev>
In-Reply-To: <518030@nixpkgs.nixlore.dev>
References: <518030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518030/commits/afae762f6913fb609907011e08e678ffd3cae004
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/professor/package.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pr/professor/package.nix b/pkgs/by-name/pr/professor/package.nix
index 63221b12a055..69c2852ff8f2 100644
--- a/pkgs/by-name/pr/professor/package.nix
+++ b/pkgs/by-name/pr/professor/package.nix
@@ -7,15 +7,15 @@
   python3,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "professor";
-  version = "2.4.2";
+  version = "2.5.8";
 
   src = fetchFromGitLab {
     owner = "hepcedar";
     repo = "professor";
-    tag = "professor-2.4.2";
-    hash = "sha256-z2Ub7SUTz4Hj3ajnzOV/QXZ+cH2v6zJv9UZM2M2y1Hg=";
+    tag = "professor-${finalAttrs.version}";
+    hash = "sha256-q1OxYnsr4xE7NSZekQq9AeMFPv1B+/VMu6ZttKPQsBs=";
     # workaround unpacking to case-sensitive filesystems
     postFetch = ''
       rm -rf $out/[Dd]ocker
@@ -23,15 +23,24 @@ stdenv.mkDerivation {
   };
 
   postPatch = ''
+    substituteInPlace configure \
+      --replace-fail '$(which $PYTHON 2> /dev/null)' '$(command -v $PYTHON)' \
+      --replace-fail '$(which $CYTHON 2> /dev/null)' '$(command -v $CYTHON)' \
+      --replace-fail '$(which $ROOTCONFIG 2> /dev/null)' '$(command -v $ROOTCONFIG)'
     substituteInPlace Makefile \
-      --replace-fail 'pip install ' 'pip install --prefix $(out) '
+      --replace-fail 'pip wheel' 'pip wheel --no-build-isolation'
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace Makefile \
       --replace-fail '-shared -o' '-shared -install_name "$(out)/$@" -o'
   '';
 
+  configureFlags = [ "--with-eigen=${eigen}" ];
+
+  env.PYTHON = "python3";
+
   nativeBuildInputs = [
+    python3
     python3.pkgs.cython
     python3.pkgs.pip
     python3.pkgs.setuptools
@@ -49,11 +58,6 @@ stdenv.mkDerivation {
     yoda
   ];
 
-  env = {
-    CPPFLAGS = toString [ "-I${eigen}/include/eigen3" ];
-    PREFIX = placeholder "out";
-  };
-
   postInstall = ''
     for prog in "$out"/bin/*; do
       wrapProgram "$prog" --set PYTHONPATH "$PYTHONPATH:$(toPythonPath "$out")"
@@ -70,4 +74,4 @@ stdenv.mkDerivation {
     maintainers = [ lib.maintainers.veprbl ];
     platforms = lib.platforms.unix;
   };
-}
+})
