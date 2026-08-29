From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] orc: specify and test meta.pkgConfigModules
Date: Sat, 29 Aug 2026 13:09:08 +0000
Message-ID: <557688.patch.87a9c3a077ee@nixpkgs.nixlore.dev>
In-Reply-To: <557688@nixpkgs.nixlore.dev>
References: <557688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557688/commits/87a9c3a077ee82fe512268d9f1ffa7210298add1
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orc/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/or/orc/package.nix b/pkgs/by-name/or/orc/package.nix
index 060c153d02f8..56099e52dcba 100644
--- a/pkgs/by-name/or/orc/package.nix
+++ b/pkgs/by-name/or/orc/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  testers,
   nix-update-script,
   fetchFromGitLab,
   meson,
@@ -70,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
       inherit (gst_all_1) gst-plugins-good gst-plugins-bad gst-plugins-ugly;
       inherit gnuradio vips;
       qt6-qtmultimedia = qt6.qtmultimedia;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
 
     updateScript = nix-update-script { };
@@ -79,6 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Oil Runtime Compiler";
     homepage = "https://gstreamer.freedesktop.org/projects/orc.html";
     changelog = "https://gitlab.freedesktop.org/gstreamer/orc/-/blob/${finalAttrs.version}/RELEASE";
+    pkgConfigModules = map (name: "${name}-${lib.versions.majorMinor finalAttrs.version}") [
+      "orc"
+      "orc-test"
+    ];
     # The source code implementing the Marsenne Twister algorithm is licensed
     # under the 3-clause BSD license. The rest is 2-clause BSD license.
     license = with lib.licenses; [
