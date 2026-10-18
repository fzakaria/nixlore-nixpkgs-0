From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unityhub: 3.19.5 -> 3.22.5
Date: Sun, 18 Oct 2026 03:44:02 +0000
Message-ID: <575480.patch.b43be7dee7c9@nixpkgs.nixlore.dev>
In-Reply-To: <575480@nixpkgs.nixlore.dev>
References: <575480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575480/commits/b43be7dee7c9854c00c235ad99ea4e9a43608a59
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unityhub/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index 2b64959ec30e..de1432867232 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "unityhub";
-  version = "3.19.5";
+  version = "3.22.5";
 
   src = fetchurl {
     url = "https://hub-dist.unity3d.com/artifactory/hub-debian-prod-local/pool/main/u/unity/unityhub_amd64/UnityHubSetup-${version}-amd64.deb";
-    hash = "sha256-WltXrcnOIJMcQVTFf/3tCPP/onQyhv3xTJ563WshJUA=";
+    hash = "sha256-+/cR+388r/EBXFB8HrX3HRx5YGUilC8h5xYxRlUyHUM=";
   };
 
   nativeBuildInputs = [
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   ];
 
   fhsEnv = buildFHSEnv {
-    pname = "${pname}-fhs-env";
+    pname = "unityhub-fhs-env";
     inherit version;
     runScript = "";
 
@@ -126,21 +126,18 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     mkdir -p $out
-    mv opt/ usr/share/ $out
+    mv usr/lib/ $out/opt/
+    mv usr/share/ $out
 
     # `/opt/unityhub/unityhub` is a shell wrapper that runs `/opt/unityhub/unityhub-bin`
     # which we don't need and overwrite with our own wrapper that uses the fhs env.
-    makeWrapper ${fhsEnv}/bin/${pname}-fhs-env $out/opt/unityhub/unityhub \
+    makeWrapper ${fhsEnv}/bin/unityhub-fhs-env $out/opt/unityhub/unityhub \
       --add-flags $out/opt/unityhub/unityhub-bin \
       --argv0 unityhub
 
     mkdir -p $out/bin
     ln -s $out/opt/unityhub/unityhub $out/bin/unityhub
 
-    # Replace absolute path in desktop file to correctly point to nix store
-    substituteInPlace $out/share/applications/unityhub.desktop \
-      --replace-fail /opt/unityhub/unityhub $out/opt/unityhub/unityhub
-
     # This file is used by auto updater to determine whether this install is
     # a .deb, .rpm, etc. Remove this to disable the auto updater, which auto
     # downloads the update, in addition to being useless.
