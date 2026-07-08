From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] crocoddyl: fix fontconfig error
Date: Wed, 08 Jul 2026 09:35:37 +0000
Message-ID: <539525.patch.d9151d769d84@nixpkgs.nixlore.dev>
In-Reply-To: <539525@nixpkgs.nixlore.dev>
References: <539525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539525/commits/d9151d769d8441420a3fc78d743489454dec4f5e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crocoddyl/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cr/crocoddyl/package.nix b/pkgs/by-name/cr/crocoddyl/package.nix
index c3ae137af093..d66f2c857466 100644
--- a/pkgs/by-name/cr/crocoddyl/package.nix
+++ b/pkgs/by-name/cr/crocoddyl/package.nix
@@ -3,6 +3,7 @@
   example-robot-data,
   jrl-cmakemodules,
   fetchFromGitHub,
+  fontconfig,
   ffmpeg,
   ipopt,
   lapack,
@@ -71,6 +72,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  # Fontconfig error: Cannot load default config file: No such file: (null)
+  env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
+
   meta = {
     description = "Crocoddyl optimal control library";
     homepage = "https://github.com/loco-3d/crocoddyl";
