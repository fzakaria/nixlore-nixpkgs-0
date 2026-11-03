From: "MCSeekeri" <mcseekeri@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umbriel: 0-unstable-2026-10-16 -> 0-unstable-2026-11-03
Date: Tue, 03 Nov 2026 03:09:07 +0000
Message-ID: <582525.patch.a1ef41535e27@nixpkgs.nixlore.dev>
In-Reply-To: <582525@nixpkgs.nixlore.dev>
References: <582525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582525/commits/a1ef41535e276409d270ab4972cb8daf13366e1e
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umbriel/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/um/umbriel/package.nix b/pkgs/by-name/um/umbriel/package.nix
index 36477a66f8ec..7348ddc6b848 100644
--- a/pkgs/by-name/um/umbriel/package.nix
+++ b/pkgs/by-name/um/umbriel/package.nix
@@ -11,6 +11,8 @@
   wlroots_0_20,
   libxkbcommon,
   libinput,
+  libei,
+  systemd,
   libdisplay-info,
   pixman,
   cairo,
@@ -24,14 +26,14 @@
   jemalloc,
   tomlplusplus,
   nlohmann_json,
-  xwayland-satellite,
+  xwayland,
   makeBinaryWrapper,
   versionCheckHook,
   unstableGitUpdater,
 }:
 stdenv.mkDerivation {
   pname = "umbriel";
-  version = "0-unstable-2026-10-16";
+  version = "0-unstable-2026-11-03";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,8 +42,8 @@ stdenv.mkDerivation {
     owner = "noctalia-dev";
     repo = "umbriel";
     # No tagged releases yet
-    rev = "5cea311e7e7d6eba3ea41f5c4ca826971340f7cc";
-    hash = "sha256-gzJplsRdXQLosa6joO3jFHN18GivNcYHc1zsw/z2bCo=";
+    rev = "e0da106317b10831e709618f52cc00bd7a9dc793";
+    hash = "sha256-zQ+Kb+qj8s+HGAU/7h2pE9gnQKeZd7jiTN+3inaCY5w=";
   };
 
   nativeBuildInputs = [
@@ -55,10 +57,11 @@ stdenv.mkDerivation {
   buildInputs = [
     wayland
     wayland-protocols
-    wayland-scanner
     wlroots_0_20
     libxkbcommon
     libinput
+    libei
+    systemd
     libdisplay-info
     pixman
     tomlplusplus
@@ -76,15 +79,13 @@ stdenv.mkDerivation {
 
   mesonBuildType = "release";
 
-  mesonInstallFlags = [ "--skip-subprojects" ];
-
   postInstall = ''
     if [ -f "$out/share/wayland-sessions/umbriel.desktop" ]; then
       substituteInPlace "$out/share/wayland-sessions/umbriel.desktop" \
         --replace-fail 'Exec=start-umbriel' "Exec=$out/bin/start-umbriel"
     fi
     wrapProgram $out/bin/umbriel \
-      --prefix PATH : ${lib.makeBinPath [ xwayland-satellite ]}
+      --prefix PATH : ${lib.makeBinPath [ xwayland ]}
   '';
 
   doCheck = true;
