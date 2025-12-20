From: "Luc Gaitskell" <me@lucg.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yosys-slang: init at 0-unstable-2026-01-31
Date: Sat, 20 Dec 2025 20:04:53 +0000
Message-ID: <472800.patch.ca86215dbdf6@nixpkgs.nixlore.dev>
In-Reply-To: <472800@nixpkgs.nixlore.dev>
References: <472800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472800/commits/ca86215dbdf6ff26bd47b4fe5cdfc9967f870f65
X-GitHub-Login: lucg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add yosys-slang plugin
---
 pkgs/by-name/yo/yosys-slang/package.nix | 53 +++++++++++++++++++++++++
 pkgs/by-name/yo/yosys/package.nix       |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/yo/yosys-slang/package.nix

diff --git a/pkgs/by-name/yo/yosys-slang/package.nix b/pkgs/by-name/yo/yosys-slang/package.nix
new file mode 100644
index 000000000000..31925161c8cc
--- /dev/null
+++ b/pkgs/by-name/yo/yosys-slang/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  yosys,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yosys-slang";
+  version = "0-unstable-2026-01-31";
+  plugin = "slang";
+
+  src = fetchFromGitHub {
+    owner = "povik";
+    repo = "yosys-slang";
+    rev = "4e1ad7c11e23cffe131aa5c478083f1d99f0c0be";
+    hash = "sha256-4uKvtBUdDYm7ZERLcjWObvkbIARANUWiz4HmZsN2AA4=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    yosys
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DYOSYS_CONFIG=${yosys}/bin/yosys-config"
+    "-DYOSYS_SLANG_REVISION=${finalAttrs.src.rev}"
+    "-DSLANG_REVISION=UNKNOWN"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/yosys/plugins
+    cp slang.so $out/share/yosys/plugins/slang.so
+    runHook postInstall
+  '';
+
+  doCheck = false; # No tests defined in the plugin itself
+
+  meta = with lib; {
+    description = "SystemVerilog frontend plugin for Yosys using the slang library";
+    homepage = "https://github.com/povik/yosys-slang";
+    license = licenses.isc;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ lucgaitskell ];
+  };
+})
diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index ee43be1a537a..b5ff8737a250 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -25,6 +25,7 @@
   makeWrapper,
   yosys-bluespec,
   yosys-ghdl,
+  yosys-slang,
   yosys-symbiflow,
   nix-update-script,
   enablePython ? true, # enable python binding
@@ -58,6 +59,7 @@ let
   allPlugins = {
     bluespec = yosys-bluespec;
     ghdl = yosys-ghdl;
+    slang = yosys-slang;
   }
   // yosys-symbiflow;
 
