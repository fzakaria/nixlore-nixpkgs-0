From: "Twingate Build Bot" <build-bot@twingate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twingate: 2026.239.6882 -> 2026.326.7275
Date: Sun, 22 Nov 2026 09:07:54 +0000
Message-ID: <591652.patch.f196ed32510c@nixpkgs.nixlore.dev>
In-Reply-To: <591652@nixpkgs.nixlore.dev>
References: <591652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591652/commits/f196ed32510c02314a234eecebf4a1f69cfcaadb
X-GitHub-Login: twingate-build-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/twingate.nix  |  2 +-
 pkgs/by-name/tw/twingate/package.nix          | 39 +++++--------------
 2 files changed, 11 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
index 14baae06bc89..4e9edf6bb23d 100644
--- a/nixos/modules/services/networking/twingate.nix
+++ b/nixos/modules/services/networking/twingate.nix
@@ -17,7 +17,7 @@ in
   config = lib.mkIf cfg.enable {
     systemd.packages = [ cfg.package ];
     systemd.services.twingate = {
-      serviceConfig.ExecStartPre = "${lib.getExe' pkgs.coreutils "cp"} -r --update=none ${cfg.package}/etc/twingate/. /etc/twingate/";
+      preStart = "cp -r --update=none ${cfg.package}/etc/twingate/. /etc/twingate/";
       wantedBy = [ "multi-user.target" ];
     };
 
diff --git a/pkgs/by-name/tw/twingate/package.nix b/pkgs/by-name/tw/twingate/package.nix
index 64c9159b1591..f1e09609d64b 100644
--- a/pkgs/by-name/tw/twingate/package.nix
+++ b/pkgs/by-name/tw/twingate/package.nix
@@ -12,25 +12,14 @@
   nixosTests,
 }:
 
-let
-  version = "2026.239.6882";
-
-  sources = {
-    x86_64-linux = {
-      url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
-      hash = "sha256-BLPXDW21LeidOAbwuTd+LrZo/hF3Zp6F56F015CXPm4=";
-    };
-    aarch64-linux = {
-      url = "https://binaries.twingate.com/client/linux/DEB/aarch64/${version}/twingate-arm64.deb";
-      hash = "sha256-EdCxpsTw1H2MS6tk++xKs66m/fXzP2wNGcv6PP/9G8I=";
-    };
-  };
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "twingate";
-  inherit version;
+  version = "2026.324.7275";
 
-  src = fetchurl sources.${stdenv.hostPlatform.system};
+  src = fetchurl {
+    url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
+    hash = "sha256-REyUeKUYIbTiGsIiDdmC+rFiwvfLuxGxnZ6T6bcHBuQ=";
+  };
 
   buildInputs = [
     dbus
@@ -54,30 +43,22 @@ stdenv.mkDerivation {
   '';
 
   installPhase = ''
-    runHook preInstall
-
     mkdir $out
     mv etc $out/
     mv usr/bin $out/bin
     mv usr/sbin/* $out/bin
     mv usr/lib $out/lib
     mv usr/share $out/share
-
-    # 2026.188 renamed the CLI to `twingate-classic`
+    # Expose the user-facing `twingate` command (no update-alternatives under Nix).
     ln -s twingate-classic $out/bin/twingate
-
-    runHook postInstall
   '';
 
   passthru.tests = { inherit (nixosTests) twingate; };
 
-  meta = {
+  meta = with lib; {
     description = "Twingate Client";
     homepage = "https://twingate.com";
-    license = lib.licenses.unfree;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
   };
 }
