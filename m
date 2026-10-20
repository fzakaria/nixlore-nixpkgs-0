From: "Basile Dura" <basile@bdura.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] orca-slicer: support darwin by repackaging the upstream dmg
Date: Tue, 20 Oct 2026 20:21:33 +0000
Message-ID: <576533.patch.55acb27cd768@nixpkgs.nixlore.dev>
In-Reply-To: <576533@nixpkgs.nixlore.dev>
References: <576533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576533/commits/55acb27cd768c5d5436cef81cd4de634bb1927df
X-GitHub-Login: bdura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca-slicer/darwin.nix  | 48 +++++++++++++++++++++++++
 pkgs/by-name/or/orca-slicer/package.nix | 25 +++++++------
 2 files changed, 63 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/or/orca-slicer/darwin.nix

diff --git a/pkgs/by-name/or/orca-slicer/darwin.nix b/pkgs/by-name/or/orca-slicer/darwin.nix
new file mode 100644
index 000000000000..d07a20d8b9b5
--- /dev/null
+++ b/pkgs/by-name/or/orca-slicer/darwin.nix
@@ -0,0 +1,48 @@
+{
+  pname,
+  version,
+  meta,
+
+  lib,
+  fetchurl,
+  stdenvNoCC,
+
+  # nativeBuildInputs
+  _7zz,
+  makeBinaryWrapper,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/OrcaSlicer/OrcaSlicer/releases/download/v${finalAttrs.version}/OrcaSlicer_Mac_universal_V${finalAttrs.version}.dmg";
+    hash = "sha256-4V57sbZiFOxulrFps4gAQXnE9fcF7/za+MgNSZLuA2Y=";
+  };
+
+  nativeBuildInputs = [
+    # The DMG is APFS, which undmg cannot read.
+    _7zz
+    makeBinaryWrapper
+  ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r OrcaSlicer.app $out/Applications
+
+    makeWrapper $out/Applications/OrcaSlicer.app/Contents/MacOS/OrcaSlicer $out/bin/orca-slicer
+
+    runHook postInstall
+  '';
+
+  meta = meta // {
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index fbabb04cc611..2254ee242ffd 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -22,15 +22,20 @@ let
       zraexy
     ];
     mainProgram = "orca-slicer";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 in
-callPackage ./linux.nix {
-  inherit
-    pname
-    version
-    meta
-    withSystemd
-    withNvidiaGLWorkaround
-    ;
-}
+if stdenvNoCC.hostPlatform.isDarwin then
+  callPackage ./darwin.nix { inherit pname version meta; }
+else
+  callPackage ./linux.nix {
+    inherit
+      pname
+      version
+      withSystemd
+      withNvidiaGLWorkaround
+      ;
+    meta = meta // {
+      platforms = lib.platforms.linux;
+    };
+  }
