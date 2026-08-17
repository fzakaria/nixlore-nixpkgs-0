From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spsdk: fix build with setuptools-scm 10
Date: Mon, 17 Aug 2026 13:34:55 +0000
Message-ID: <553661.patch.6f522c8ed6cd@nixpkgs.nixlore.dev>
In-Reply-To: <553661@nixpkgs.nixlore.dev>
References: <553661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553661/commits/6f522c8ed6cda3ce26873dcb941c3b7becdbbc0b
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failed in buildPhase:

    ERROR Unmet dependencies:
        setuptools_scm<10
                  wanted: <10
                found: 10.0.5

pypa/build runs with --no-isolation, so it validates
[build-system] requires against the build environment. The existing
pythonRelaxDeps entry for setuptools_scm does not help there, because
that mechanism rewrites the wheel runtime metadata instead.

Patch the upper bound out of pyproject.toml. Upstream still declares
setuptools_scm<10 on the v3.10.0 tag and on master, so a version bump
does not remove the need for this patch.

Two further pins from requirements.txt failed once the wheel built and
pythonRuntimeDepsCheckHook ran:

    - chardet<6 not satisfied by version 6.0.0.post1
    - setuptools<81,>75 not satisfied by version 83.0.0

Relax both. spsdk never imports chardet; the pin is an upstream
workaround for psf/requests#7223. spsdk reads entry points through
importlib_metadata rather than pkg_resources, so it does not import
setuptools at run time either.

The full test suite passes: 5351 passed, 94 skipped, 26 deselected,
1 xfailed, 6 xpassed.

Reported downstream at https://github.com/nix-community/zephyr-nix/issues/58

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/development/python-modules/spsdk/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
index ac6ad10303c7..3af3e4393f0a 100644
--- a/pkgs/development/python-modules/spsdk/default.nix
+++ b/pkgs/development/python-modules/spsdk/default.nix
@@ -62,12 +62,18 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-eA18DvQ0IIZtseJXXXMiFYkaOwBIhVXNaWiAObIj55I=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools_scm<10" "setuptools_scm"
+  '';
+
   build-system = [
     setuptools
     setuptools-scm
   ];
 
   pythonRelaxDeps = [
+    "chardet"
     "cryptography"
     "filelock"
     "importlib-metadata"
@@ -75,6 +81,7 @@ buildPythonPackage (finalAttrs: {
     "prettytable"
     "requests"
     "ruamel.yaml.clib"
+    "setuptools"
     "setuptools_scm"
     "typing-extensions"
   ];
