From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitMinimal: enable rust support
Date: Sun, 27 Sep 2026 09:37:53 +0000
Message-ID: <567405.patch.6e9e4313d59b@nixpkgs.nixlore.dev>
In-Reply-To: <567405@nixpkgs.nixlore.dev>
References: <567405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567405/commits/6e9e4313d59bb75af147f04e14c65121711cd71b
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git 3.0 will require Rust, so we should get this out of the way now.
---
 pkgs/by-name/wa/wasilibc/package.nix            | 17 +++++++++++++++--
 .../python-modules/hatch-vcs/default.nix        |  7 +++++++
 pkgs/top-level/all-packages.nix                 |  2 +-
 3 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasilibc/package.nix b/pkgs/by-name/wa/wasilibc/package.nix
index a9dcd85aed88..7441969f2190 100644
--- a/pkgs/by-name/wa/wasilibc/package.nix
+++ b/pkgs/by-name/wa/wasilibc/package.nix
@@ -13,6 +13,15 @@
   firefox-esr-unwrapped,
 }:
 
+let
+  # This pin basically never gets updated.
+  headers = fetchFromGitHub {
+    owner = "WebAssembly";
+    repo = "WASI";
+    rev = "59cbe140561db52fc505555e859de884e0ee7f00";
+    hash = "sha256-qCZI+aQfzddO7J5OY5SphrcyAuwGecNQveVZycVMfXM=";
+  };
+in
 stdenvNoLibc.mkDerivation (finalAttrs: {
   pname = "wasilibc";
   version = "32";
@@ -23,14 +32,18 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
     owner = "WebAssembly";
     repo = "wasi-libc";
     tag = "wasi-sdk-${finalAttrs.version}";
-    hash = "sha256-iP/SFYvO8zQMwwbY4VvIboO+Kx195L9brpMq8cbsA7c=";
-    fetchSubmodules = true;
+    hash = "sha256-7SL/205NkcbJvGsNYX3tjOjwM418y7z0QCUe4WDu4ls=";
+    # We don't use `fetchSubmodules` here to avoid a cycle between `gitMinimal` -> `rustc` -> LLVM -> bintools -> rustc
   };
 
   patches = [
     ./0000-relax-version-bounds.patch
   ];
 
+  postPatch = ''
+    ln -s ${headers} tools/wasi-headers
+  '';
+
   nativeBuildInputs = [
     cmake
     lld
diff --git a/pkgs/development/python-modules/hatch-vcs/default.nix b/pkgs/development/python-modules/hatch-vcs/default.nix
index 85eeb8176a0e..8e96371db704 100644
--- a/pkgs/development/python-modules/hatch-vcs/default.nix
+++ b/pkgs/development/python-modules/hatch-vcs/default.nix
@@ -6,6 +6,9 @@
   gitMinimal,
   hatchling,
   setuptools-scm,
+
+  doCheck ? false, # `gitMinimal` for tests depends on Rust, which depends on LLVM, which depends on `hatch-vcs`. So, disable tests by default to easily break the cycle.
+  hatch-vcs,
 }:
 
 buildPythonPackage rec {
@@ -26,6 +29,8 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
+  inherit doCheck;
+
   nativeCheckInputs = [
     gitMinimal
     pytestCheckHook
@@ -38,6 +43,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "hatch_vcs" ];
 
+  passthru.tests.withChecks = hatch-vcs.override { doCheck = true; };
+
   meta = {
     changelog = "https://github.com/ofek/hatch-vcs/releases/tag/v${version}";
     description = "Plugin for Hatch that uses your preferred version control system (like Git) to determine project versions";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cce505519d7..50e898deae7a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1077,8 +1077,8 @@ with pkgs;
     osxkeychainSupport = false;
     pythonSupport = false;
     perlSupport = false;
-    rustSupport = false; # Needed for bootstrap
     withpcre2 = false;
+    cargo = cargo.override { auditable = false; }; # Break `cargo-auditable` -> `fetch-cargo-vendor` -> `nix-prefetch-git` -> `gitMinimal` cycle
     curl = if stdenv.hostPlatform.isFreeBSD then curlMinimal else curl; # Needed for FreeBSD bootstrap
   };
 
