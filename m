From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] vapoursynth-nnedi3cl: drop
Date: Wed, 07 Oct 2026 07:01:05 +0000
Message-ID: <571200.patch.76e382d5b98d@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/76e382d5b98d1e35f0e0d1360a37c2334a5c49ea
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../va/vapoursynth-nnedi3cl/package.nix       | 50 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/va/vapoursynth-nnedi3cl/package.nix

diff --git a/pkgs/by-name/va/vapoursynth-nnedi3cl/package.nix b/pkgs/by-name/va/vapoursynth-nnedi3cl/package.nix
deleted file mode 100644
index 7161df33ccfd..000000000000
--- a/pkgs/by-name/va/vapoursynth-nnedi3cl/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  boost,
-  vapoursynth,
-  opencl-headers,
-  ocl-icd,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vapoursynth-nnedi3cl";
-  version = "8";
-
-  src = fetchFromGitHub {
-    owner = "HomeOfVapourSynthEvolution";
-    repo = "VapourSynth-NNEDI3CL";
-    tag = "r${finalAttrs.version}";
-    hash = "sha256-zW/qEtZTDJOTarXbXhv+nks25eePutLDpLck4TuMKUk=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    boost
-    vapoursynth
-    ocl-icd
-    opencl-headers
-  ];
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace-fail "vapoursynth_dep.get_pkgconfig_variable('libdir')" "get_option('libdir')"
-  '';
-
-  meta = {
-    description = "Filter for VapourSynth";
-    homepage = "https://github.com/HomeOfVapourSynthEvolution/VapourSynth-NNEDI3CL";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ snaki ];
-    platforms = lib.platforms.x86_64;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 714084d5fb76..d78e0b5a2212 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2902,6 +2902,7 @@ mapAliases {
   valum = throw "'valum' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   vamp.vampSDK = throw "'vamp.vampSDK' has been renamed to/replaced by 'vamp-plugin-sdk'"; # Converted to throw 2025-10-27
   vapoursynth-nnedi3 = throw "'vapoursynth-nnedi3' has been removed per upstream. Use vapoursynth-znedi3 instead."; # Added 2026-04-20
+  vapoursynth-nnedi3cl = throw "'vapoursynth-nnedi3' has been removed as it was archived upstream and no longer supports the latest vapoursynth."; # Added 2026-11-10
   varnish60 = throw "varnish 6.0 has been removed as it used unmaintaned dependencies. Please upgrade to 'varnish80' or 'vinyl-cache_9'."; # Added 2026-05-29
   varnish60Packages = throw "varnish 6.0 has been removed as it used unmaintained dependencies.  Please upgrade to 'varnish80' or 'vinyl-cache_9'."; # Added 2026-05-29
   varnish77 = throw "varnish 7.7 is EOL. Please upgrade to 'varnish80' or 'vinyl-cache_9'."; # Added 2026-05-01
