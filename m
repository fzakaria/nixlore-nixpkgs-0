From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] libasn1c: refactor and move to pkgs/by-name
Date: Mon, 02 Feb 2026 01:31:10 +0000
Message-ID: <486114.patch.6a41df472d20@nixpkgs.nixlore.dev>
In-Reply-To: <486114@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114/commits/6a41df472d208befeb71250943b1d337a9657abf
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/li/libasn1c/package.nix      | 43 +++++++++++++++++++++++
 pkgs/servers/osmocom/libasn1c/default.nix | 43 -----------------------
 pkgs/top-level/all-packages.nix           |  1 -
 3 files changed, 43 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/li/libasn1c/package.nix
 delete mode 100644 pkgs/servers/osmocom/libasn1c/default.nix

diff --git a/pkgs/by-name/li/libasn1c/package.nix b/pkgs/by-name/li/libasn1c/package.nix
new file mode 100644
index 000000000000..941eacf4ea6d
--- /dev/null
+++ b/pkgs/by-name/li/libasn1c/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  autoreconfHook,
+  fetchFromGitHub,
+  pkg-config,
+  talloc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libasn1c";
+  version = "0.9.38";
+
+  src = fetchFromGitHub {
+    owner = "osmocom";
+    repo = "libasn1c";
+    tag = finalAttrs.version;
+    hash = "sha256-cnXcUvP6WwHVvpdsIVsMkizlLyg9KMwVj8XYX/nIfic=";
+  };
+
+  postPatch = ''
+    echo "${finalAttrs.version}" > .tarball-version
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    talloc
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Runtime library of Lev Walkin's asn1c split out as separate library";
+    homepage = "https://github.com/osmocom/libasn1c/";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/servers/osmocom/libasn1c/default.nix b/pkgs/servers/osmocom/libasn1c/default.nix
deleted file mode 100644
index 01eb7cf3bd45..000000000000
--- a/pkgs/servers/osmocom/libasn1c/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoreconfHook,
-  fetchFromGitHub,
-  pkg-config,
-  talloc,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libasn1c";
-  version = "0.9.38";
-
-  src = fetchFromGitHub {
-    owner = "osmocom";
-    repo = "libasn1c";
-    rev = version;
-    hash = "sha256-cnXcUvP6WwHVvpdsIVsMkizlLyg9KMwVj8XYX/nIfic=";
-  };
-
-  postPatch = ''
-    echo "${version}" > .tarball-version
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    talloc
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Runtime library of Lev Walkin's asn1c split out as separate library";
-    homepage = "https://github.com/osmocom/libasn1c/";
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6eaf5d77c5af..21a0fdf8a6ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6752,7 +6752,6 @@ with pkgs;
 
   libappindicator-gtk2 = libappindicator.override { gtkVersion = "2"; };
   libappindicator-gtk3 = libappindicator.override { gtkVersion = "3"; };
-  libasn1c = callPackage ../servers/osmocom/libasn1c/default.nix { };
 
   libbass = (callPackage ../development/libraries/audio/libbass { }).bass;
   libbass_fx = (callPackage ../development/libraries/audio/libbass { }).bass_fx;
