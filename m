From: "qb114514" <GNUqb114514@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.foundrytools: init at 0.1.5
Date: Sat, 24 Jan 2026 06:18:10 +0000
Message-ID: <483275.patch.20b6d30d2c40@nixpkgs.nixlore.dev>
In-Reply-To: <483275@nixpkgs.nixlore.dev>
References: <483275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483275/commits/20b6d30d2c40be405fdf44c434f078f7818f4871
X-GitHub-Login: GNUqb114514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has a newer version, but it can't be packed since one of
its dependencies, afdko, is too old.
---
 .../python-modules/foundrytools/default.nix   | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/foundrytools/default.nix

diff --git a/pkgs/development/python-modules/foundrytools/default.nix b/pkgs/development/python-modules/foundrytools/default.nix
new file mode 100644
index 000000000000..4966e9a45dba
--- /dev/null
+++ b/pkgs/development/python-modules/foundrytools/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  afdko,
+  cffsubr,
+  defcon,
+  dehinter,
+  fonttools,
+  ttfautohint-py,
+  ufo2ft,
+  ufolib2,
+  ufo-extractor,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "foundrytools";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ftCLI";
+    repo = "FoundryTools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dmMu9FTr754ax6dSfz1cn/CgmMVbEECQgyZaW+66UrU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    afdko
+    cffsubr
+    defcon
+    dehinter
+    fonttools
+    ttfautohint-py
+    ufo-extractor
+    ufo2ft
+    ufolib2
+  ];
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    description = "Library for working with fonts in Python";
+    homepage = "https://github.com/ftCLI/FoundryTools";
+    changelog = "https://github.com/ftCLI/FoundryTools/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      qb114514
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0d9569b21b91..c1ba8dcb4d02 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5832,6 +5832,8 @@ self: super: with self; {
     inherit (pkgs) foundationdb;
   };
 
+  foundrytools = callPackage ../development/python-modules/foundrytools { };
+
   fountains = callPackage ../development/python-modules/fountains { };
 
   foxdot = callPackage ../development/python-modules/foxdot { };
