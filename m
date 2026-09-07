From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rucio: un-pin from python 3.12
Date: Mon, 07 Sep 2026 04:29:18 +0000
Message-ID: <560765.patch.0e07179b8db4@nixpkgs.nixlore.dev>
In-Reply-To: <560765@nixpkgs.nixlore.dev>
References: <560765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560765/commits/0e07179b8db42504b11076f51c93fc72bba8aeb1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rucio was pinned to python312Packages since 2025-06-04 because
python313Packages.future failed to evaluate, which in turn broke
pyjwkest (a transitive dependency via oic, needed for OIDC support),
per the pinned tracking issue
https://github.com/CZ-NIC/pyoidc/issues/649.

pyjwkest's dependency on 'future' was actually unused and has since
been patched out in nixpkgs (dbefe89d9e3c, "pyjwkest: remove 'future'
dependency to fix build", 2025-12-02), so oic/pyjwkest now evaluate
and build fine on python 3.13/3.14 without needing 'future' at all.

- Remove the now-stale `disabled = pythonAtLeast "3.13";` guard (and
  the now-unused `pythonAtLeast` argument) from rucio's default.nix.
- Switch pkgs/by-name/ru/rucio/package.nix back to using the default
  python3Packages instead of pinning to python312Packages.

Verified with `nix-build -A rucio` (now builds successfully against
python 3.14, the current default interpreter) and
`nix-instantiate --eval -A python313Packages.oic` /
`python313Packages.pyjwkest` both evaluating fine.

Assisted-by: Claude Sonnet 5 <noreply@anthropic.com>
(cherry picked from commit f03ef86703d26d22ac8c01fe7bda09f5ebfde0c6)
---
 pkgs/by-name/ru/rucio/package.nix                 | 4 +---
 pkgs/development/python-modules/rucio/default.nix | 4 ----
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/ru/rucio/package.nix b/pkgs/by-name/ru/rucio/package.nix
index f20e5cf3e5e6..0c19d4838ef3 100644
--- a/pkgs/by-name/ru/rucio/package.nix
+++ b/pkgs/by-name/ru/rucio/package.nix
@@ -1,3 +1 @@
-# Pinned to python 3.12 while python313Packages.future does not evaluate and
-# until https://github.com/CZ-NIC/pyoidc/issues/649 is resolved
-{ python312Packages }: with python312Packages; toPythonApplication rucio
+{ python3Packages }: with python3Packages; toPythonApplication rucio
diff --git a/pkgs/development/python-modules/rucio/default.nix b/pkgs/development/python-modules/rucio/default.nix
index 8385c8a03ce8..38f5cc59aa8e 100644
--- a/pkgs/development/python-modules/rucio/default.nix
+++ b/pkgs/development/python-modules/rucio/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
 
   # build-system
   packaging,
@@ -54,9 +53,6 @@ buildPythonPackage {
   inherit version src;
   pyproject = true;
 
-  # future-1.0.0 not supported for interpreter python3.13
-  disabled = pythonAtLeast "3.13";
-
   pythonRelaxDeps = true;
 
   pythonRemoveDeps = [ "boto" ];
