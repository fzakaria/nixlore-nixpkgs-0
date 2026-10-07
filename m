From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] vapoursynth-znedi3: move under pythonPackages
Date: Wed, 07 Oct 2026 07:01:06 +0000
Message-ID: <571200.patch.4673aa552da6@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/4673aa552da6b6cc84a3d395502d7d15a9fd27a8
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/va/vapoursynth-znedi3/package.nix | 55 ------------------
 .../vapoursynth-znedi3/default.nix            | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 +-
 3 files changed, 61 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/va/vapoursynth-znedi3/package.nix
 create mode 100644 pkgs/development/python-modules/vapoursynth-znedi3/default.nix

diff --git a/pkgs/by-name/va/vapoursynth-znedi3/package.nix b/pkgs/by-name/va/vapoursynth-znedi3/package.nix
deleted file mode 100644
index c2beb5c92dfc..000000000000
--- a/pkgs/by-name/va/vapoursynth-znedi3/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  vapoursynth,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vapoursynth-znedi3";
-  version = "3.3";
-
-  src = fetchFromGitHub {
-    fetchSubmodules = true;
-    owner = "sekrit-twc";
-    repo = "znedi3";
-    tag = "r${finalAttrs.version}";
-    hash = "sha256-47QqqNkN1FuEaOrhhOOPFUGeXh2GJ3Vj35K271CFyoA=";
-  };
-
-  buildInputs = [ vapoursynth ];
-
-  postPatch = ''
-    rm -rf vsxx/vapoursynth
-    ln -s ${vapoursynth}/include/vapoursynth vsxx/vapoursynth
-  '';
-
-  makeFlags = [
-    "CPPFLAGS=-DNNEDI3_WEIGHTS_PATH='\"$(out)/share/nnedi3/nnedi3_weights.bin\"'"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isx86 [
-    "X86=1"
-    "X86_AVX512=1"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D -t $out/lib/vapoursynth vsznedi3.so
-    install -D -m644 -t $out/share/nnedi3 nnedi3_weights.bin
-
-    runHook postInstall
-  '';
-
-  meta = {
-    inherit (vapoursynth.meta) platforms;
-    description = "Filter for VapourSynth";
-    homepage = "https://github.com/sekrit-twc/znedi3";
-    license = with lib.licenses; [
-      gpl2Plus
-      wtfpl
-      lgpl21
-    ];
-    maintainers = with lib.maintainers; [ snaki ];
-  };
-})
diff --git a/pkgs/development/python-modules/vapoursynth-znedi3/default.nix b/pkgs/development/python-modules/vapoursynth-znedi3/default.nix
new file mode 100644
index 000000000000..1feaa708aafe
--- /dev/null
+++ b/pkgs/development/python-modules/vapoursynth-znedi3/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  toPythonModule,
+  python,
+  fetchFromGitHub,
+  buildPythonPackage,
+  vapoursynth,
+}:
+
+toPythonModule (
+  stdenv.mkDerivation (finalAttrs: {
+    pname = "vapoursynth-znedi3";
+    version = "3.3";
+
+    src = fetchFromGitHub {
+      fetchSubmodules = true;
+      owner = "sekrit-twc";
+      repo = "znedi3";
+      rev = "r${finalAttrs.version}";
+      hash = "sha256-47QqqNkN1FuEaOrhhOOPFUGeXh2GJ3Vj35K271CFyoA=";
+    };
+
+    buildInputs = [ vapoursynth ];
+
+    postPatch = ''
+      ln -s $(vapoursynth get-include) vsxx/vapoursynth
+    '';
+
+    makeFlags = [
+      "CPPFLAGS=-DNNEDI3_WEIGHTS_PATH='\"$(out)/share/nnedi3/nnedi3_weights.bin\"'"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isx86 [
+      "X86=1"
+      "X86_AVX512=1"
+    ];
+
+    installPhase = ''
+      runHook preInstall
+      install -Dt "$out/${python.sitePackages}/vapoursynth/plugins" vsznedi3.so
+      install -m644 -Dt "$out/share/nnedi3" nnedi3_weights.bin
+      runHook postInstall
+    '';
+
+    meta = {
+      inherit (vapoursynth.meta) platforms;
+      description = "Filter for VapourSynth";
+      homepage = "https://github.com/sekrit-twc/znedi3";
+      license = with lib.licenses; [
+        gpl2Plus
+        wtfpl
+        lgpl21
+      ];
+      maintainers = with lib.maintainers; [ snaki ];
+    };
+  })
+)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ef63482a0f4..6044d70e0e17 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22670,11 +22670,13 @@ self: super: with self; {
 
   vapoursynth = callPackage ../development/python-modules/vapoursynth { };
 
-  vapoursynth-mvtools = callPackage ../development/python-modules/vapoursynth-mvtools { };
+  vapoursynth-bestsource = callPackage ../development/python-modules/vapoursynth-bestsource { };
 
   vapoursynth-eedi3 = callPackage ../development/python-modules/vapoursynth-eedi3 { };
 
-  vapoursynth-bestsource = callPackage ../development/python-modules/vapoursynth-bestsource { };
+  vapoursynth-mvtools = callPackage ../development/python-modules/vapoursynth-mvtools { };
+
+  vapoursynth-znedi3 = callPackage ../development/python-modules/vapoursynth-znedi3 { };
 
   variants = callPackage ../development/python-modules/variants { };
 
