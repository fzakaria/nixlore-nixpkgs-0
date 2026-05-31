From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babl: enable strictDeps and structuredAttrs
Date: Sun, 31 May 2026 11:26:23 +0000
Message-ID: <526301.patch.710c91cc204d@nixpkgs.nixlore.dev>
In-Reply-To: <526301@nixpkgs.nixlore.dev>
References: <526301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526301/commits/710c91cc204df5ee1e292d6fcae3983ad3d54691
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/babl/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ba/babl/package.nix b/pkgs/by-name/ba/babl/package.nix
index 75fe2176ff4c..7bf1420226bf 100644
--- a/pkgs/by-name/ba/babl/package.nix
+++ b/pkgs/by-name/ba/babl/package.nix
@@ -31,6 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
     ./dev-prefix.patch
   ];
 
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -44,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     lcms2
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     "-Dprefix-dev=${placeholder "dev"}"
     # On Linux, this would be disabled by default but we have -Dauto_features=enabled.
@@ -61,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/doc" "$devdoc"
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Image pixel format conversion library";
     mainProgram = "babl";
