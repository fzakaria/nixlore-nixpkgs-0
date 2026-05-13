From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openzwave: drop
Date: Wed, 13 May 2026 22:34:30 +0000
Message-ID: <519942.patch.10d3bafe233a@nixpkgs.nixlore.dev>
In-Reply-To: <519942@nixpkgs.nixlore.dev>
References: <519942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519942/commits/10d3bafe233aeebd8811731885b6c6ecbf603b14
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is no longer maintained; see the "NOTICE: This project is no
longer being maintained" note in
https://github.com/OpenZWave/open-zwave#readme.

Consider using zwave-js-server, the Home Assistant project's TypeScript
reimplementation of the Z-Wave stack.
---
 pkgs/by-name/op/openzwave/package.nix | 68 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 68 deletions(-)
 delete mode 100644 pkgs/by-name/op/openzwave/package.nix

diff --git a/pkgs/by-name/op/openzwave/package.nix b/pkgs/by-name/op/openzwave/package.nix
deleted file mode 100644
index a593b6c93ed4..000000000000
--- a/pkgs/by-name/op/openzwave/package.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  doxygen,
-  fontconfig,
-  graphviz-nox,
-  libxml2,
-  pkg-config,
-  which,
-  systemd,
-}:
-
-stdenv.mkDerivation {
-  pname = "openzwave";
-  version = "1.6-unstable-2022-11-17";
-
-  src = fetchFromGitHub {
-    owner = "OpenZWave";
-    repo = "open-zwave";
-    rev = "3fff11d246a0d558d26110e1db6bd634a1b347c0";
-    hash = "sha256-CLK2MeoTmZ8GMKb1OAZFNLyc4C+k+REK2w+WQxZv0/E=";
-  };
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  nativeBuildInputs = [
-    doxygen
-    fontconfig
-    graphviz-nox
-    libxml2
-    pkg-config
-    which
-  ];
-
-  buildInputs = [ systemd ];
-
-  hardeningDisable = [ "format" ];
-
-  enableParallelBuilding = true;
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-  ];
-
-  env = {
-    FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
-    FONTCONFIG_PATH = "${fontconfig.out}/etc/fonts/";
-  };
-
-  postPatch = ''
-    substituteInPlace cpp/src/Options.cpp \
-      --replace /etc/openzwave $out/etc/openzwave
-    substituteInPlace cpp/build/Makefile  \
-      --replace "-Werror" "-Werror -Wno-format"
-  '';
-
-  meta = {
-    description = "C++ library to control Z-Wave Networks via a USB Z-Wave Controller";
-    homepage = "http://www.openzwave.net/";
-    license = lib.licenses.gpl3;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c94f1eb11bd1..5ac49d96524f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1605,6 +1605,7 @@ mapAliases {
   opensyclWithRocm = throw "'opensyclWithRocm' has been renamed to/replaced by 'adaptivecppWithRocm'"; # Converted to throw 2025-10-27
   opentofu-ls = warnAlias "'opentofu-ls' has been renamed to 'tofu-ls'" tofu-ls; # Added 2025-06-10
   opentracing-cpp = throw "'opentracingc-cpp' has been removed as it was archived upstream in 2024"; # Added 2025-10-19
+  openzwave = throw "openzwave was removed because upstream is no longer maintained. Consider using zwave-js-server"; # Added 2026-05-14
   opera = throw "'opera' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-05-19
   opusTools = warnAlias "'opusTools' has been renamed to 'opus-tools'" opus-tools; # Added 2026-02-12
   orogene = throw "'orogene' uses a wasm-specific fork of async-tar that is vulnerable to CVE-2025-62518, which is not supported by its upstream"; # Added 2025-10-24
