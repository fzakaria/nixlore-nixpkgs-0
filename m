From: "Katalin Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open5gs{,-webui}: fix webui
Date: Mon, 15 Sep 2025 18:43:33 +0000
Message-ID: <443241.patch.37f4e53db569@nixpkgs.nixlore.dev>
In-Reply-To: <443241@nixpkgs.nixlore.dev>
References: <443241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443241/commits/37f4e53db56923761952cacf15a1f8f26d820f66
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it is now, the built webui won’t work since to be able to start
it, it needs node_modules and the .next directory. Restore the normal
NPM installPhase which will copy all the necessary files.

The webui isn’t used during the main open5gs build, so move it to
its own separate package.
---
 pkgs/by-name/op/open5gs-webui/package.nix | 13 +++++++++++++
 pkgs/by-name/op/open5gs/package.nix       | 20 --------------------
 2 files changed, 13 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/by-name/op/open5gs-webui/package.nix

diff --git a/pkgs/by-name/op/open5gs-webui/package.nix b/pkgs/by-name/op/open5gs-webui/package.nix
new file mode 100644
index 000000000000..76d6c28d1241
--- /dev/null
+++ b/pkgs/by-name/op/open5gs-webui/package.nix
@@ -0,0 +1,13 @@
+{
+  buildNpmPackage,
+  open5gs,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "${open5gs.pname}-webui";
+  inherit (open5gs) src version meta;
+
+  sourceRoot = "${finalAttrs.src.name}/webui";
+
+  npmDepsHash = "sha256-IpqineYa15GBqoPDJ7RpaDsq+MQIIDcdq7yhwmH4Lzo=";
+})
diff --git a/pkgs/by-name/op/open5gs/package.nix b/pkgs/by-name/op/open5gs/package.nix
index a632a445d2f0..5cd935064901 100644
--- a/pkgs/by-name/op/open5gs/package.nix
+++ b/pkgs/by-name/op/open5gs/package.nix
@@ -1,7 +1,5 @@
 {
   stdenv,
-  nodejs,
-  buildNpmPackage,
   lib,
   fetchFromGitHub,
   meson,
@@ -62,21 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2k+S+OXfdskJPtDUFSxb/+2UZcUiOZzRSSGgsEJWolc=";
   };
 
-  webui = buildNpmPackage {
-    pname = finalAttrs.pname + "-webui";
-    inherit (finalAttrs) src version meta;
-
-    sourceRoot = "${finalAttrs.src.name}/webui";
-
-    npmDepsHash = "sha256-IpqineYa15GBqoPDJ7RpaDsq+MQIIDcdq7yhwmH4Lzo=";
-
-    installPhase = ''
-      rm -rf node_modules
-      mkdir $out
-      cp -r * $out
-    '';
-  };
-
   nativeBuildInputs = [
     meson
     ninja
@@ -113,9 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
     cp -R --no-preserve=mode,ownership ${finalAttrs.diameter} subprojects/freeDiameter
     cp -R --no-preserve=mode,ownership ${finalAttrs.libtins} subprojects/libtins
     cp -R --no-preserve=mode,ownership ${finalAttrs.promc} subprojects/prometheus-client-c
-
-    rm -rf webui/*
-    cp -r ${finalAttrs.webui}/* webui/
   '';
 
   postInstall = ''
