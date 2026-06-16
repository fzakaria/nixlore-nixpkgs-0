From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmstate: fix install logic to not do a rebuild
Date: Tue, 16 Jun 2026 01:57:57 +0000
Message-ID: <532161.patch.e460aa50b691@nixpkgs.nixlore.dev>
In-Reply-To: <532161@nixpkgs.nixlore.dev>
References: <532161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532161/commits/e460aa50b691e05eceb903761c387e5d15ee3d14
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmstate/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nm/nmstate/package.nix b/pkgs/by-name/nm/nmstate/package.nix
index c6814571555e..9d01eced5704 100644
--- a/pkgs/by-name/nm/nmstate/package.nix
+++ b/pkgs/by-name/nm/nmstate/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   fetchurl,
   rustPlatform,
@@ -40,10 +41,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libfaketime
   ];
 
-  postInstall = ''
-    ln -s ../target rust/target
+  # don't use cargoInstallHook's installPhase because the Makefile handles installing both the binaries and the extra files
+  installPhase = ''
+    runHook preInstall
+
+    # the target location and layout created by cargoBuildHook is different than what the Makefile expects
+    substituteInPlace Makefile \
+      --replace-fail 'rust/target/release' 'target/${stdenv.hostPlatform.rust.cargoShortTarget}/release'
+
     source_date=$(date --utc --date=@$SOURCE_DATE_EPOCH "+%F %T")
     PREFIX=$out LIBDIR=$out/lib RELEASE=1 SKIP_PYTHON_INSTALL=1 faketime -f "$source_date" make install
+
+    runHook postInstall
   '';
 
   meta = {
