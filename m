From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.deprecated-crypt-alternative: init at 3.13.0
Date: Sat, 08 Nov 2025 18:17:37 +0000
Message-ID: <459829.patch.d3f16d51476b@nixpkgs.nixlore.dev>
In-Reply-To: <459829@nixpkgs.nixlore.dev>
References: <459829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459829/commits/d3f16d51476b41467a405c8e73ad56551e2e4851
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deprecated-crypt-alternative/default.nix  | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/deprecated-crypt-alternative/default.nix

diff --git a/pkgs/development/python-modules/deprecated-crypt-alternative/default.nix b/pkgs/development/python-modules/deprecated-crypt-alternative/default.nix
new file mode 100644
index 000000000000..d1c74968cb0c
--- /dev/null
+++ b/pkgs/development/python-modules/deprecated-crypt-alternative/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  libxcrypt-legacy,
+}:
+buildPythonPackage rec {
+  pname = "deprecated-crypt-alternative";
+  version = "3.13.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "youknowone";
+    repo = "python-deadlib";
+    tag = "v${version}";
+    hash = "sha256-vhGFTd1yXL4Frqli5D1GwOatwByDjvcP8sxgkdu6Jqg=";
+  };
+
+  sourceRoot = "${src.name}/_crypt";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit
+      pname
+      version
+      src
+      sourceRoot
+      ;
+    hash = "sha256-KR1fOqextBFpGLytZsEyBQALEhAnP3LT2E5VaaOqkS0=";
+  };
+
+  build-system = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  buildInputs = [ libxcrypt-legacy ];
+
+  nativeCheckInputs = [ rustPlatform.cargoCheckHook ];
+
+  meta = {
+    homepage = "https://github.com/youknowone/python-deadlib";
+    license = lib.licenses.lgpl2;
+    maintainers = [ lib.maintainers.quantenzitrone ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ecc31ff35bc8..80c5246ff599 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3671,6 +3671,10 @@ self: super: with self; {
 
   deprecated = callPackage ../development/python-modules/deprecated { };
 
+  deprecated-crypt-alternative =
+    callPackage ../development/python-modules/deprecated-crypt-alternative
+      { };
+
   deprecation = callPackage ../development/python-modules/deprecation { };
 
   deprecation-alias = callPackage ../development/python-modules/deprecation-alias { };
