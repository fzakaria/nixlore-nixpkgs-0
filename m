From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rauc: 1.14 -> 1.15
Date: Tue, 11 Nov 2025 07:10:47 +0000
Message-ID: <460589.patch.bc362fee7082@nixpkgs.nixlore.dev>
In-Reply-To: <460589@nixpkgs.nixlore.dev>
References: <460589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460589/commits/bc362fee70820bac1bb47beb0bfecd6fd54970c6
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rauc/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ra/rauc/package.nix b/pkgs/by-name/ra/rauc/package.nix
index 4ee055688382..3cb31bd45f72 100644
--- a/pkgs/by-name/ra/rauc/package.nix
+++ b/pkgs/by-name/ra/rauc/package.nix
@@ -19,17 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rauc";
-  version = "1.14";
+  version = "1.15";
 
   src = fetchFromGitHub {
     owner = "rauc";
     repo = "rauc";
     rev = "v${version}";
-    sha256 = "sha256-tpynDSCQ8E5DE82BvIJ2lEmwFQQpyYkV9UqjKKlArpw=";
-  };
-
-  passthru = {
-    updateScript = nix-update-script { };
+    sha256 = "sha256-TnOpWLJREbx707W3W2w1WkMQoV6R2A5+jA4hGIT8V9E=";
   };
 
   enableParallelBuilding = true;
@@ -63,12 +59,16 @@ stdenv.mkDerivation rec {
     (lib.mesonOption "systemdcatalogdir" "${placeholder "out"}/lib/systemd/catalog")
   ];
 
-  meta = with lib; {
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
     description = "Safe and secure software updates for embedded Linux";
     homepage = "https://rauc.io";
-    license = licenses.lgpl21Only;
-    maintainers = with maintainers; [ emantor ];
-    platforms = with platforms; linux;
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ emantor ];
+    platforms = with lib.platforms; linux;
     mainProgram = "rauc";
   };
 }
