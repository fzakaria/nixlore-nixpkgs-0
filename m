From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] axel: migrate to by-name
Date: Wed, 11 Feb 2026 21:53:12 +0000
Message-ID: <489553.patch.8ad0f6692345@nixpkgs.nixlore.dev>
In-Reply-To: <489553@nixpkgs.nixlore.dev>
References: <489553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489553/commits/8ad0f66923456352fe39cd9e418941d3d70bf1fe
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ax/axel/package.nix       | 56 ++++++++++++++++++++++++++
 pkgs/tools/networking/axel/default.nix | 56 --------------------------
 pkgs/top-level/all-packages.nix        |  4 --
 3 files changed, 56 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/ax/axel/package.nix
 delete mode 100644 pkgs/tools/networking/axel/default.nix

diff --git a/pkgs/by-name/ax/axel/package.nix b/pkgs/by-name/ax/axel/package.nix
new file mode 100644
index 000000000000..9183e500511e
--- /dev/null
+++ b/pkgs/by-name/ax/axel/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  autoconf-archive,
+  pkg-config,
+  gettext,
+  openssl,
+  txt2man,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "axel";
+  version = "2.17.14";
+
+  src = fetchFromGitHub {
+    owner = "axel-download-accelerator";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-5GUna5k8GhAx1Xe8n9IvXT7IO6gksxCLh+sMANlxTBM=";
+  };
+
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail "AM_GNU_GETTEXT_VERSION([0.11.1])" "AM_GNU_GETTEXT_VERSION([0.12])"
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    autoconf-archive
+    txt2man
+  ];
+
+  buildInputs = [
+    gettext
+    openssl
+  ];
+
+  installFlags = [ "ETCDIR=${placeholder "out"}/etc" ];
+
+  postInstall = ''
+    mkdir -p $out/share/doc
+    cp doc/axelrc.example $out/share/doc/axelrc.example
+  '';
+
+  meta = {
+    description = "Console downloading program with some features for parallel connections for faster downloading";
+    homepage = "https://github.com/axel-download-accelerator/axel";
+    maintainers = with lib.maintainers; [ pSub ];
+    platforms = with lib.platforms; unix;
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "axel";
+  };
+}
diff --git a/pkgs/tools/networking/axel/default.nix b/pkgs/tools/networking/axel/default.nix
deleted file mode 100644
index 9c06651ff328..000000000000
--- a/pkgs/tools/networking/axel/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  autoconf-archive,
-  pkg-config,
-  gettext,
-  libssl,
-  txt2man,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "axel";
-  version = "2.17.14";
-
-  src = fetchFromGitHub {
-    owner = "axel-download-accelerator";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-5GUna5k8GhAx1Xe8n9IvXT7IO6gksxCLh+sMANlxTBM=";
-  };
-
-  postPatch = ''
-    substituteInPlace configure.ac \
-      --replace-fail "AM_GNU_GETTEXT_VERSION([0.11.1])" "AM_GNU_GETTEXT_VERSION([0.12])"
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    autoconf-archive
-    txt2man
-  ];
-
-  buildInputs = [
-    gettext
-    libssl
-  ];
-
-  installFlags = [ "ETCDIR=${placeholder "out"}/etc" ];
-
-  postInstall = ''
-    mkdir -p $out/share/doc
-    cp doc/axelrc.example $out/share/doc/axelrc.example
-  '';
-
-  meta = {
-    description = "Console downloading program with some features for parallel connections for faster downloading";
-    homepage = "https://github.com/axel-download-accelerator/axel";
-    maintainers = with lib.maintainers; [ pSub ];
-    platforms = with lib.platforms; unix;
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "axel";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb7b195c2e66..c9f3fed0ac60 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1559,10 +1559,6 @@ with pkgs;
     withLibdnssdCompat = true;
   };
 
-  axel = callPackage ../tools/networking/axel {
-    libssl = openssl;
-  };
-
   babelfish = callPackage ../shells/fish/babelfish.nix { };
 
   bat-extras = recurseIntoAttrs (lib.makeScope newScope (import ../tools/misc/bat-extras));
