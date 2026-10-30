From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beamPackages.livebook: move to finalAttrs
Date: Fri, 30 Oct 2026 19:50:37 +0000
Message-ID: <581107.patch.950b7d42fb24@nixpkgs.nixlore.dev>
In-Reply-To: <581107@nixpkgs.nixlore.dev>
References: <581107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581107/commits/950b7d42fb2489f5bcafe67b6839b7e051d5aa86
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../beam-modules/livebook/default.nix           | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/beam-modules/livebook/default.nix b/pkgs/development/beam-modules/livebook/default.nix
index b0dddae68a04..4865b39d2376 100644
--- a/pkgs/development/beam-modules/livebook/default.nix
+++ b/pkgs/development/beam-modules/livebook/default.nix
@@ -13,7 +13,7 @@
   nix-update-script,
 }:
 
-beamPackages.mixRelease rec {
+beamPackages.mixRelease (finalAttrs: {
   pname = "livebook";
   version = "0.19.9";
 
@@ -28,19 +28,19 @@ beamPackages.mixRelease rec {
   src = fetchFromGitHub {
     owner = "livebook-dev";
     repo = "livebook";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-VpYxsbfQl5sS4G1iqD/gkEohqlwiFi/Wyj8kiG0Pc4I=";
   };
 
   mixFodDeps = beamPackages.fetchMixDeps {
-    pname = "mix-deps-${pname}";
-    inherit src version;
+    pname = "mix-deps-${finalAttrs.pname}";
+    inherit (finalAttrs) src version;
     hash = "sha256-T74RmUORPdNibxdl+bRGyYyOdnKs1TyjtdutLtfLNLM=";
   };
 
   node_modules = stdenv.mkDerivation {
-    pname = "${pname}-node_modules";
-    inherit src version;
+    pname = "${finalAttrs.pname}-node_modules";
+    inherit (finalAttrs) src version;
     nativeBuildInputs = [
       bun
       writableTmpDirAsHomeHook
@@ -80,7 +80,7 @@ beamPackages.mixRelease rec {
   '';
 
   preBuild = ''
-    cp -r ${node_modules}/node_modules assets/node_modules
+    cp -r ${finalAttrs.node_modules}/node_modules assets/node_modules
     chmod -R +w assets/node_modules
     ln -sf ../../deps/phoenix assets/node_modules/phoenix
     ln -sf ../../deps/phoenix_html assets/node_modules/phoenix_html
@@ -125,6 +125,7 @@ beamPackages.mixRelease rec {
     license = lib.licenses.asl20;
     homepage = "https://livebook.dev/";
     description = "Automate code & data workflows with interactive Elixir notebooks";
+    changelog = "https://github.com/livebook-dev/livebook/releases/tag/v${finalAttrs.version}";
     mainProgram = "livebook";
     maintainers = with lib.maintainers; [
       munksgaard
@@ -136,4 +137,4 @@ beamPackages.mixRelease rec {
       lib.teams.ngi
     ];
   };
-}
+})
