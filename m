From: "Jademalo" <386846+Jademalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrct2: add overrides for rct1/2 installation paths
Date: Fri, 03 Apr 2026 16:31:26 +0000
Message-ID: <506337.patch.1c58afac2754@nixpkgs.nixlore.dev>
In-Reply-To: <506337@nixpkgs.nixlore.dev>
References: <506337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506337/commits/1c58afac2754de2085935d7f973a9247c7f35b62
X-GitHub-Login: Jademalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index 485fe8258b63..a50dcec94865 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -25,12 +25,16 @@
   libpthread-stubs,
   libvorbis,
   libzip,
+  makeWrapper,
   nlohmann_json,
   openssl,
   pkg-config,
   speexdsp,
   zlib,
   withDiscordRpc ? false,
+  # Paths to RCT1 and RCT2 installs can be specified to have them added as a wrapped argument
+  rct1Path ? null,
+  rct2Path ? null,
 }:
 
 let
@@ -75,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
     unzip
+    makeWrapper
   ];
 
   buildInputs = [
@@ -140,6 +145,12 @@ stdenv.mkDerivation (finalAttrs: {
       + (versionCheck "TITLE_SEQUENCE" title-sequences-version)
     );
 
+  postInstall = ''
+    wrapProgram $out/bin/openrct2 \
+      ${lib.optionalString (rct1Path != null) "--add-flags '--rct1-data-path=\"${rct1Path}\"'"} \
+      ${lib.optionalString (rct2Path != null) "--add-flags '--rct2-data-path=\"${rct2Path}\"'"}
+  '';
+
   meta = {
     description = "Open source re-implementation of RollerCoaster Tycoon 2 (original game required)";
     homepage = "https://openrct2.io/";
