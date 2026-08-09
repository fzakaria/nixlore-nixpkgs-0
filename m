From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bumpfontversion: drop
Date: Sun, 09 Aug 2026 13:28:47 +0000
Message-ID: <550789.patch.004b2b225fe3@nixpkgs.nixlore.dev>
In-Reply-To: <550789@nixpkgs.nixlore.dev>
References: <550789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550789/commits/004b2b225fe3fa1981309e18bd9ef2ea03c22fc1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bumpfontversion/default.nix               | 53 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bumpfontversion/default.nix

diff --git a/pkgs/development/python-modules/bumpfontversion/default.nix b/pkgs/development/python-modules/bumpfontversion/default.nix
deleted file mode 100644
index 7c0699bdd3c7..000000000000
--- a/pkgs/development/python-modules/bumpfontversion/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pythonRelaxDepsHook,
-  poetry-core,
-  fonttools,
-  openstep-plist,
-  ufolib2,
-  glyphslib,
-  bump2version,
-}:
-
-buildPythonPackage rec {
-  pname = "bumpfontversion";
-  version = "0.4.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "simoncozens";
-    repo = "bumpfontversion";
-    tag = "v${version}";
-    hash = "sha256-qcKZGv/KeeSRBq4SdnuZlurp0CUs40iEQjw9/1LltUg=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'poetry>=' 'poetry-core>=' \
-      --replace-fail 'poetry.masonry.api' 'poetry.core.masonry.api'
-  '';
-
-  nativeBuildInputs = [ pythonRelaxDepsHook ];
-
-  pythonRelaxDeps = [ "glyphslib" ];
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    fonttools
-    openstep-plist
-    ufolib2
-    glyphslib
-    bump2version
-  ];
-
-  meta = {
-    description = "Version-bump your font sources";
-    homepage = "https://github.com/simoncozens/bumpfontversion";
-    license = lib.licenses.asl20;
-    mainProgram = "bumpfontversion";
-    maintainers = with lib.maintainers; [ jopejoe1 ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e30d144010e4..4339befc4f41 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -151,6 +151,7 @@ mapAliases {
   BTrees = throw "'BTrees' has been renamed to/replaced by 'btrees'"; # Converted to throw 2025-10-29
   btsmarthub_devicelist = throw "'btsmarthub_devicelist' has been renamed to/replaced by 'btsmarthub-devicelist'"; # Converted to throw 2025-10-29
   bugzilla = throw "'bugzilla' has been renamed to/replaced by 'python-bugzilla'"; # Converted to throw 2025-10-29
+  bumpfontversion = throw "'bumpfontversion' has been removed as its no longer used"; # added 2026-08-09
   bunch = throw "bunch has been removed as it is unmaintained since inception"; # added 2025-05-31
   bz2file = throw "'bz2file' has beem removed, as it was not longed maintained upstream since 2020"; # added 2025-08-26
   calysto-scheme = throw "'calysto-scheme' has been removed as it is no longer maintained upstream"; # Added 2026-01-31
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 733cdd484cf1..5920c7a83c45 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2730,8 +2730,6 @@ self: super: with self; {
 
   bump2version = callPackage ../development/python-modules/bump2version { };
 
-  bumpfontversion = callPackage ../development/python-modules/bumpfontversion { };
-
   bumps = callPackage ../development/python-modules/bumps { };
 
   bundlewrap = callPackage ../development/python-modules/bundlewrap { };
