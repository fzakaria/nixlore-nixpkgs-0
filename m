From: "Twingate Build Bot" <build-bot@twingate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twingate: 2026.160.6555 -> 2026.190.6704
Date: Thu, 09 Jul 2026 12:30:59 +0000
Message-ID: <539971.patch.439102a0e388@nixpkgs.nixlore.dev>
In-Reply-To: <539971@nixpkgs.nixlore.dev>
References: <539971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539971/commits/439102a0e3885853940ee24a7ba5a836d9968ce3
X-GitHub-Login: twingate-build-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twingate/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tw/twingate/package.nix b/pkgs/by-name/tw/twingate/package.nix
index b0abdad761ed..5c5e3442f2b9 100644
--- a/pkgs/by-name/tw/twingate/package.nix
+++ b/pkgs/by-name/tw/twingate/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "twingate";
-  version = "2026.160.6555";
+  version = "2026.190.6704";
 
   src = fetchurl {
     url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
-    hash = "sha256-Sk2pALZtcraNpca6wkDiPCvWgU0hYlSeiwwszfZeKeM=";
+    hash = "sha256-B666/S+Jzu+hOVhJiTdbwBLLXiH9y0WahaMjKMpPl9E=";
   };
 
   buildInputs = [
@@ -49,14 +49,16 @@ stdenv.mkDerivation rec {
     mv usr/sbin/* $out/bin
     mv usr/lib $out/lib
     mv usr/share $out/share
+    # Expose the user-facing `twingate` command (no update-alternatives under Nix).
+    ln -s twingate-classic $out/bin/twingate
   '';
 
   passthru.tests = { inherit (nixosTests) twingate; };
 
-  meta = {
+  meta = with lib; {
     description = "Twingate Client";
     homepage = "https://twingate.com";
-    license = lib.licenses.unfree;
+    license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
   };
 }
