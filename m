From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syphon: init at 5-unstable-2026-09-21
Date: Fri, 04 Dec 2026 19:04:21 +0000
Message-ID: <597607.patch.eba52523d691@nixpkgs.nixlore.dev>
In-Reply-To: <597607@nixpkgs.nixlore.dev>
References: <597607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597607/commits/eba52523d691229bc10deb1fdd09cd98a7036742
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syphon/package.nix | 84 ++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/sy/syphon/package.nix

diff --git a/pkgs/by-name/sy/syphon/package.nix b/pkgs/by-name/sy/syphon/package.nix
new file mode 100644
index 000000000000..4b533d28ce75
--- /dev/null
+++ b/pkgs/by-name/sy/syphon/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  xcbuildHook,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "syphon";
+  version = "5-unstable-2026-09-21";
+
+  src = fetchFromGitHub {
+    owner = "Syphon";
+    repo = "Syphon-Framework";
+    rev = "f4761677a45b8034a3c2069ec0f3d2553da81fba";
+    hash = "sha256-WJk7vW7az2Ac6a0JqxIpwdl7n73EUZT/tZImwTRLvEg=";
+  };
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  # Apple's Metal compiler only ships with Xcode, so xcbuild skips the shader:
+  # compile it from source (its one header inlined) when a server starts.
+  postPatch = ''
+    substituteInPlace SyphonMetalShaders.metal \
+      --replace-fail '#include "SyphonServerMetalTypes.h"' "$(< SyphonServerMetalTypes.h)"
+    substituteInPlace SyphonServerRendererMetal.m \
+      --replace-fail 'newDefaultLibraryWithBundle:bundle' \
+        'newLibraryWithSource:[NSString stringWithContentsOfURL:[bundle URLForResource:@"SyphonMetalShaders" withExtension:@"metal"] encoding:NSUTF8StringEncoding error:NULL] options:nil'
+  '';
+
+  nativeBuildInputs = [ xcbuildHook ];
+
+  # xcbuild lacks Xcode's framework product type, which links a dylib with
+  # its final install name and keeps the headers where clang looks for them
+  xcbuildFlags = [
+    "-target"
+    "Syphon"
+    "-configuration"
+    "Release"
+    "MODULE_CACHE_DIR=$(OBJROOT)/ModuleCache"
+    "MACH_O_TYPE=mh_dylib"
+    "OTHER_LDFLAGS=-Wl,-install_name,${placeholder "out"}/Library/Frameworks/Syphon.framework/Versions/A/Syphon"
+  ];
+
+  preBuild = ''
+    mkdir -p Products/Release/Syphon.framework
+    ln -s Contents/Headers Products/Release/Syphon.framework/Headers
+  '';
+
+  # xcbuild lays the framework out like an app; install the versioned layout
+  installPhase = ''
+    runHook preInstall
+
+    framework=$out/Library/Frameworks/Syphon.framework
+    install -d $framework/Versions
+    cp -a Products/Release/Syphon.framework/Contents $framework/Versions/A
+    cd $framework/Versions/A
+    mv MacOS/Syphon . && rmdir MacOS
+    mv Info.plist Resources/
+    install -m644 -t Resources $NIX_BUILD_TOP/$sourceRoot/SyphonMetalShaders.metal
+    ln -s A ../Current
+    ln -s Versions/Current/{Syphon,Headers,Modules,Resources} $framework/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Framework for sharing video frames between macOS applications in realtime";
+    longDescription = ''
+      Syphon allows applications to share frames - full frame rate video or
+      stills - with one another in realtime, using the GPU. It is used by
+      VJ, live video and creative coding tools as well as OBS Studio.
+    '';
+    homepage = "https://github.com/Syphon/Syphon-Framework";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.darwin;
+  };
+}
