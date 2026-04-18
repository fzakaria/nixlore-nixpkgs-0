From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phonetisaurus: migrate to by-name, fix GCC errors, modernize
Date: Sat, 18 Apr 2026 14:30:33 +0000
Message-ID: <511161.patch.ff0d874f9b18@nixpkgs.nixlore.dev>
In-Reply-To: <511161@nixpkgs.nixlore.dev>
References: <511161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511161/commits/ff0d874f9b18ec7fb47c2e9d48e3b08ad04bac68
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phonetisaurus/package.nix     | 61 +++++++++++++++++++
 .../libraries/phonetisaurus/default.nix       | 37 -----------
 pkgs/top-level/all-packages.nix               | 11 ----
 3 files changed, 61 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/ph/phonetisaurus/package.nix
 delete mode 100644 pkgs/development/libraries/phonetisaurus/default.nix

diff --git a/pkgs/by-name/ph/phonetisaurus/package.nix b/pkgs/by-name/ph/phonetisaurus/package.nix
new file mode 100644
index 000000000000..bfe27b8a6428
--- /dev/null
+++ b/pkgs/by-name/ph/phonetisaurus/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  pkg-config,
+  python3,
+  openfst,
+}:
+
+let
+  openfst' = openfst.overrideAttrs (old: rec {
+    version = "1.7.9";
+    src = fetchurl {
+      url = "http://www.openfst.org/twiki/pub/FST/FstDownload/openfst-${version}.tar.gz";
+      hash = "sha256-kxmusx0eKVCuJUSYhOJVzCvJ36+Yf2AVkHY+YaEPvd4=";
+    };
+
+    postPatch = (old.postPatch or "") + ''
+      # Fix the 's_' typo that breaks modern GCC
+      substituteInPlace src/include/fst/bi-table.h \
+        --replace-fail "selector_(table.s_)" "selector_(table.selector_)"
+
+      # Fix invalid unique_ptr assignments for modern C++ standards
+      substituteInPlace src/include/fst/fst.h \
+        --replace-fail "isymbols_ = impl.isymbols_ ? impl.isymbols_->Copy() : nullptr;" "isymbols_.reset(impl.isymbols_ ? impl.isymbols_->Copy() : nullptr);" \
+        --replace-fail "osymbols_ = impl.osymbols_ ? impl.osymbols_->Copy() : nullptr;" "osymbols_.reset(impl.osymbols_ ? impl.osymbols_->Copy() : nullptr);"
+    '';
+  });
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "phonetisaurus";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "AdolfVonKleist";
+    repo = "phonetisaurus";
+    tag = finalAttrs.version;
+    hash = "sha256-Lt7xKLrpcLw8ouLfCJZdWDb0XfrmW+LM+fe8st3B8ow=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    python3
+    openfst'
+  ];
+
+  meta = {
+    description = "Framework for Grapheme-to-phoneme models for speech recognition using the OpenFst framework";
+    inherit (finalAttrs.src.meta) homepage;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ mic92 ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/phonetisaurus/default.nix b/pkgs/development/libraries/phonetisaurus/default.nix
deleted file mode 100644
index 88ceae922233..000000000000
--- a/pkgs/development/libraries/phonetisaurus/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  openfst,
-  pkg-config,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "phonetisaurus";
-  version = "0.9.1";
-
-  src = fetchFromGitHub {
-    owner = "AdolfVonKleist";
-    repo = "phonetisaurus";
-    rev = version;
-    sha256 = "1b18s5zz0l0fhqh9n9jnmgjz2hzprwzf6hx5a12zibmmam3qyriv";
-  };
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    python3
-    openfst
-  ];
-
-  meta = {
-    description = "Framework for Grapheme-to-phoneme models for speech recognition using the OpenFst framework";
-    inherit (src.meta) homepage;
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ mic92 ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79f255ec1773..7f10934e5deb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11022,17 +11022,6 @@ with pkgs;
   vdrPlugins = recurseIntoAttrs (callPackage ../applications/video/vdr/plugins.nix { });
   wrapVdr = callPackage ../applications/video/vdr/wrapper.nix { };
 
-  phonetisaurus = callPackage ../development/libraries/phonetisaurus {
-    # https://github.com/AdolfVonKleist/Phonetisaurus/issues/70
-    openfst = openfst.overrideAttrs rec {
-      version = "1.7.9";
-      src = fetchurl {
-        url = "http://www.openfst.org/twiki/pub/FST/FstDownload/openfst-${version}.tar.gz";
-        hash = "sha256-kxmusx0eKVCuJUSYhOJVzCvJ36+Yf2AVkHY+YaEPvd4=";
-      };
-    };
-  };
-
   compressDrv = callPackage ../build-support/compress-drv { };
 
   compressDrvWeb = callPackage ../build-support/compress-drv/web.nix { };
