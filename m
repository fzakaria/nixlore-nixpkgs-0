From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.{poetry-core,tomlkit}: disable checks
Date: Thu, 20 Aug 2026 11:42:43 +0000
Message-ID: <554671.patch.a06da6e62a89@nixpkgs.nixlore.dev>
In-Reply-To: <554671@nixpkgs.nixlore.dev>
References: <554671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554671/commits/a06da6e62a89b6b9f7e250c6c22997e63ff7285d
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid bootstrap issues caused by packages required when running the
checks, skip the check phase as part of building poetcy-core and
tomlkit.  To avoid losing the benefit of those checks, add them back in
outside the dependency chain within `passthru.tests`.
---
 .../python-modules/poetry-core/default.nix            |  9 +++++++++
 pkgs/development/python-modules/tomlkit/default.nix   | 11 ++++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/poetry-core/default.nix b/pkgs/development/python-modules/poetry-core/default.nix
index fd6933f9ca15..a23cba74ed2e 100644
--- a/pkgs/development/python-modules/poetry-core/default.nix
+++ b/pkgs/development/python-modules/poetry-core/default.nix
@@ -26,6 +26,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-Io2VpLxnJesO4QohsunD7ogr87NiNjGeTmEl9wFswkw=";
   };
 
+  # Disable checks by default, as checks require gitMinimal, which eventually
+  # depends on hatchling, which depends on tomlkit, which depends on
+  # poetry-core, leading to infinite recursion.
+  doCheck = false;
+
   nativeCheckInputs = [
     build
     gitMinimal
@@ -56,6 +61,10 @@ buildPythonPackage (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-int-conversion";
 
+  # In passthru.tests, build with the check phase enabled, since that'll be
+  # outside the bootstrap dependency chain.
+  passthru.tests.withChecks = finalAttrs.finalPackage.overrideAttrs { doCheck = true; };
+
   meta = {
     changelog = "https://github.com/python-poetry/poetry-core/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Poetry PEP 517 Build Backend";
diff --git a/pkgs/development/python-modules/tomlkit/default.nix b/pkgs/development/python-modules/tomlkit/default.nix
index 8a6556de6954..73d1e3e04341 100644
--- a/pkgs/development/python-modules/tomlkit/default.nix
+++ b/pkgs/development/python-modules/tomlkit/default.nix
@@ -21,7 +21,12 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-fRqey6MIZjghGxOBTqeckN1U3RGZNWQ3bzqpInH1x6M=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ (poetry-core.overridePythonAttrs { doCheck = false; }) ];
+
+  # Disable checks by default, as checks require pytest, which eventually
+  # depends on hatchling, which depends on tomlkit, leading to infinite
+  # recursion.
+  doCheck = false;
 
   nativeCheckInputs = [
     pyyaml
@@ -30,6 +35,10 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "tomlkit" ];
 
+  # In passthru.tests, build with the check phase enabled, since that'll be
+  # outside the bootstrap dependency chain.
+  passthru.tests.withChecks = finalAttrs.finalPackage.overrideAttrs { doCheck = true; };
+
   meta = {
     homepage = "https://github.com/sdispater/tomlkit";
     changelog = "https://github.com/sdispater/tomlkit/blob/${finalAttrs.version}/CHANGELOG.md";
