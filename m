From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] armagetronad: 0.2.9.3.0 -> 0.2.9.3.1
Date: Sun, 18 Oct 2026 06:49:00 +0000
Message-ID: <575508.patch.d40d2aa5e651@nixpkgs.nixlore.dev>
In-Reply-To: <575508@nixpkgs.nixlore.dev>
References: <575508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575508/commits/d40d2aa5e6515e5e079c8975c58fc962ef6fa1d8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 24386c6b4126c2a7a1ee03fedfe3ac9391fa0a2c)
---
 pkgs/by-name/ar/armagetronad/package.nix | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ar/armagetronad/package.nix b/pkgs/by-name/ar/armagetronad/package.nix
index bc8e1d1dbb79..3bbb42495fbc 100644
--- a/pkgs/by-name/ar/armagetronad/package.nix
+++ b/pkgs/by-name/ar/armagetronad/package.nix
@@ -46,14 +46,20 @@ let
           repo = "armagetronad";
           inherit rev hash;
         };
+
+      # abseil (via protobuf) requires C++20, but configure prefers C++17.
+      cxx20PostPatch = ''
+        substituteInPlace configure.ac \
+          --replace-fail "AX_CXXFLAGS_GCC_OPTION(-std=c++17)" "AX_CXXFLAGS_GCC_OPTION(-std=c++20)"
+      '';
     in
     {
       # https://gitlab.com/armagetronad/armagetronad/-/tags
       ${latestVersionMajor} =
         let
-          version = "${latestVersionMajor}.3.0";
+          version = "${latestVersionMajor}.3.1";
           rev = "v${version}";
-          hash = "sha256-xoUb0AAhaiAYA88Sn5/CfofMjGkYDLsCPVKwzHGz1XA=";
+          hash = "sha256-uC6GPt4ddnsKW2EnkDdqP9Cj4rbunbwty6hpE/ZiXJA=";
         in
         dedicatedServer: {
           inherit version;
@@ -72,8 +78,8 @@ let
       # https://gitlab.com/armagetronad/armagetronad/-/commits/trunk/?ref_type=heads
       ${unstableVersionMajor} =
         let
-          rev = "16da4a669d4c4d269132a903228918c2a8b87b08";
-          hash = "sha256-nTTJwxnTYP3kBxSMNpcYaKfMVGF6U/pYa2r10d8YdCE=";
+          rev = "bd705b0b659399194a2472ae52e523d1124ea90d";
+          hash = "sha256-66rX8C8L4hZ1GgE+J3mh0O/dGvdymLbv1VwtdaV5s6c=";
         in
         dedicatedServer: {
           version = "${unstableVersionMajor}-${lib.substring 0 8 rev}";
@@ -93,14 +99,18 @@ let
             SDL2_image
             SDL2_mixer
           ];
-          extraNativeBuildInputs = [ bison ];
+          extraNativeBuildInputs = [
+            bison
+            protobuf.dev
+          ];
+          postPatch = cxx20PostPatch;
         };
 
       # https://gitlab.com/armagetronad/armagetronad/-/commits/hack-0.2.8-sty+ct+ap/?ref_type=heads
       "${latestVersionMajor}-sty+ct+ap" =
         let
-          rev = "b74df624eae13e919b4b04f9b18043bce9d04431";
-          hash = "sha256-tjEcgyYxaGgHiIH8y9xYM7HEpgZa7DEWIVqK8r0dmaY=";
+          rev = "940b919d0f309274293cd0d090d2116091d6b641";
+          hash = "sha256-bOUy0t8cbJdbororhEtAufE7mKTQAn/82UNi4U5kyqI=";
         in
         dedicatedServer: {
           version = "${latestVersionMajor}-sty+ct+ap-${lib.substring 0 8 rev}";
