From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libbassopus: init at 2.4.3.1
Date: Wed, 18 Mar 2026 16:32:35 +0000
Message-ID: <501068.patch.92c5ec27800d@nixpkgs.nixlore.dev>
In-Reply-To: <501068@nixpkgs.nixlore.dev>
References: <501068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501068/commits/92c5ec27800d559d2e3927b32af7fe0643157c7c
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/audio/libbass/default.nix       | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 29 insertions(+)

diff --git a/pkgs/development/libraries/audio/libbass/default.nix b/pkgs/development/libraries/audio/libbass/default.nix
index 020f7aa1f095..e82ce43dbe80 100644
--- a/pkgs/development/libraries/audio/libbass/default.nix
+++ b/pkgs/development/libraries/audio/libbass/default.nix
@@ -114,6 +114,31 @@ let
       };
       buildInputs = [ libbass ];
     };
+
+    bassopus = {
+      h = {
+        linux = "c/bassopus.h";
+        darwin = "c/bassopus.h";
+      };
+      version = "2.4.3.1";
+      so = {
+        i686_linux = "libs/x86/libbassopus.so";
+        x86_64-linux = "libs/x86_64/libbassopus.so";
+        armv7l-linux = "libs/armhf/libbassopus.so";
+        aarch64-linux = "libs/aarch64/libbassopus.so";
+        x86_64-darwin = "libbassopus.dylib";
+        aarch64-darwin = "libbassopus.dylib";
+      };
+      url = {
+        linux = "https://web.archive.org/web/20260318004727/https://www.un4seen.com/files/bassopus24-linux.zip";
+        darwin = "https://web.archive.org/web/20260319021519/https://www.un4seen.com/files/bassopus24-osx.zip";
+      };
+      hash = {
+        linux = "sha256-eFqgsUjyypCqXohySCCq5OKPijTA+XulhQzQsMnaX1E=";
+        darwin = "sha256-g19vA+FdGSbBuiH9OG+4zZL4QZnHYADSDMVEaiIny64=";
+      };
+      buildInputs = [ libbass ];
+    };
   };
 
   dropBass =
@@ -122,6 +147,9 @@ let
       pname = "lib${name}";
       inherit (bass) version;
 
+      __structuredAttrs = true;
+      strictDeps = true;
+
       src = fetchurl {
         url = bass.url.${stdenv.hostPlatform.parsed.kernel.name};
         hash = bass.hash.${stdenv.hostPlatform.parsed.kernel.name};
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15a349229925..9db00abe5dd9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5469,6 +5469,7 @@ with pkgs;
   libbass_fx = (callPackage ../development/libraries/audio/libbass { }).bass_fx;
   libbassmidi = (callPackage ../development/libraries/audio/libbass { }).bassmidi;
   libbassmix = (callPackage ../development/libraries/audio/libbass { }).bassmix;
+  libbassopus = (callPackage ../development/libraries/audio/libbass { }).bassopus;
 
   libcamera-qcam = callPackage ../by-name/li/libcamera/package.nix { withQcam = true; };
 
