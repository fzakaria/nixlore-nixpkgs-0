From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pktgen: 24.10.3 -> 26.03.0
Date: Tue, 23 Jun 2026 14:17:33 +0000
Message-ID: <534604.patch.1baf495cd742@nixpkgs.nixlore.dev>
In-Reply-To: <534604@nixpkgs.nixlore.dev>
References: <534604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534604/commits/1baf495cd74251d579be979c2ac5438dadd6b91f
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pktgen/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pk/pktgen/package.nix b/pkgs/by-name/pk/pktgen/package.nix
index 2c7cf0cc9f32..21bb364784e3 100644
--- a/pkgs/by-name/pk/pktgen/package.nix
+++ b/pkgs/by-name/pk/pktgen/package.nix
@@ -14,17 +14,21 @@
   gtk2,
   which,
   withGtk ? false,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pktgen";
-  version = "24.10.3";
+  version = "26.03.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "pktgen";
     repo = "Pktgen-DPDK";
-    rev = "pktgen-${finalAttrs.version}";
-    sha256 = "sha256-6KC1k+LWNSU/mdwcUKjCaq8pGOcO+dFzeXX4PJm0QgE=";
+    tag = "pktgen-${finalAttrs.version}";
+    hash = "sha256-GNBo0WsHevoge97gUgDdNygCHSA5fQ/73ibsTvDvVYI=";
   };
 
   nativeBuildInputs = [
@@ -57,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
-    substituteInPlace lib/common/lscpu.h --replace /usr/bin/lscpu ${util-linux}/bin/lscpu
+    substituteInPlace lib/common/lscpu.h --replace /usr/bin/lscpu ${lib.getExe' util-linux "lscpu"}
   '';
 
   postInstall = ''
@@ -66,6 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
     rm -rf $out/include $out/lib
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Traffic generator powered by DPDK";
     homepage = "http://dpdk.org/";
