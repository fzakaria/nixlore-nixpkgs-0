From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/29] bucklespring: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:40 +0000
Message-ID: <453254.patch.7e66f437ab7e@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/7e66f437ab7ecbb5bf18555bd111a6a74eb57f35
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/bucklespring/default.nix            | 74 -------------------
 .../bu/bucklespring-libinput/package.nix      | 71 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 3 files changed, 72 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/applications/audio/bucklespring/default.nix
 create mode 100644 pkgs/by-name/bu/bucklespring-libinput/package.nix

diff --git a/pkgs/applications/audio/bucklespring/default.nix b/pkgs/applications/audio/bucklespring/default.nix
deleted file mode 100644
index a20e15feb87c..000000000000
--- a/pkgs/applications/audio/bucklespring/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-
-  legacy ? false,
-  libinput,
-
-  pkg-config,
-  makeWrapper,
-
-  openal,
-  alure,
-  libXtst,
-  libX11,
-}:
-
-let
-  inherit (lib) optionals;
-in
-stdenv.mkDerivation rec {
-  pname = "bucklespring";
-  version = "1.5.1";
-
-  src = fetchFromGitHub {
-    owner = "zevv";
-    repo = "bucklespring";
-    rev = "v${version}";
-    sha256 = "0prhqibivxzmz90k79zpwx3c97h8wa61rk5ihi9a5651mnc46mna";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-  ];
-
-  buildInputs = [
-    openal
-    alure
-  ]
-  ++ optionals legacy [
-    libXtst
-    libX11
-  ]
-  ++ optionals (!legacy) [ libinput ];
-
-  makeFlags = optionals (!legacy) [ "libinput=1" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/wav
-    cp -r $src/wav $out/share/.
-    install -D ./buckle.desktop $out/share/applications/buckle.desktop
-    install -D ./buckle $out/bin/buckle
-    wrapProgram $out/bin/buckle --add-flags "-p $out/share/wav"
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Nostalgia bucklespring keyboard sound";
-    mainProgram = "buckle";
-    longDescription = ''
-      When built with libinput (wayland or bare console),
-      users need to be in the input group to use this:
-      <code>users.users.alice.extraGroups = [ "input" ];</code>
-    '';
-    homepage = "https://github.com/zevv/bucklespring";
-    license = licenses.gpl2Only;
-    platforms = platforms.unix;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/bu/bucklespring-libinput/package.nix b/pkgs/by-name/bu/bucklespring-libinput/package.nix
new file mode 100644
index 000000000000..8a7f15686481
--- /dev/null
+++ b/pkgs/by-name/bu/bucklespring-libinput/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  legacy ? false,
+  libinput,
+
+  pkg-config,
+  makeWrapper,
+
+  openal,
+  alure,
+  libXtst,
+  libX11,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bucklespring";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "zevv";
+    repo = "bucklespring";
+    tag = "v${finalAttrs.version}";
+    sha256 = "0prhqibivxzmz90k79zpwx3c97h8wa61rk5ihi9a5651mnc46mna";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    openal
+    alure
+  ]
+  ++ lib.optionals legacy [
+    libXtst
+    libX11
+  ]
+  ++ lib.optionals (!legacy) [ libinput ];
+
+  makeFlags = lib.optionals (!legacy) [ "libinput=1" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/wav
+    cp -r $src/wav $out/share/.
+    install -D ./buckle.desktop $out/share/applications/buckle.desktop
+    install -D ./buckle $out/bin/buckle
+    wrapProgram $out/bin/buckle --add-flags "-p $out/share/wav"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Nostalgia bucklespring keyboard sound";
+    mainProgram = "buckle";
+    longDescription = ''
+      When built with libinput (wayland or bare console),
+      users need to be in the input group to use this:
+      <code>users.users.alice.extraGroups = [ "input" ];</code>
+    '';
+    homepage = "https://github.com/zevv/bucklespring";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0401cffebfb..fb44f2079ea4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1595,9 +1595,8 @@ with pkgs;
 
   blocksat-cli = with python3Packages; toPythonApplication blocksat-cli;
 
+  bucklespring-x11 = callPackage ../by-name/bu/bucklespring-libinput/package.nix { legacy = true; };
   bucklespring = bucklespring-x11;
-  bucklespring-libinput = callPackage ../applications/audio/bucklespring { };
-  bucklespring-x11 = callPackage ../applications/audio/bucklespring { legacy = true; };
 
   buildbotPackages = recurseIntoAttrs (
     callPackage ../development/tools/continuous-integration/buildbot { }
