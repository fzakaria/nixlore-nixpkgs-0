From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ffado: libxmlxx3 -> expat, remove glibmm
Date: Thu, 03 Sep 2026 12:35:06 +0000
Message-ID: <559517.patch.e48e4af429f1@nixpkgs.nixlore.dev>
In-Reply-To: <559517@nixpkgs.nixlore.dev>
References: <559517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559517/commits/e48e4af429f18ea30753f8d7370497a4c0ef1c89
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffado/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ff/ffado/package.nix b/pkgs/by-name/ff/ffado/package.nix
index ad0e41e2c3c7..3f2c8adfb0ca 100644
--- a/pkgs/by-name/ff/ffado/package.nix
+++ b/pkgs/by-name/ff/ffado/package.nix
@@ -5,12 +5,11 @@
   dbus,
   dbus_cplusplus,
   fetchurl,
-  glibmm_2_4,
   libavc1394,
   libconfig,
   libiec61883,
   libraw1394,
-  libxmlxx3,
+  expat,
   pkg-config,
   python3,
   scons,
@@ -93,17 +92,17 @@ stdenv.mkDerivation rec {
     "BINDIR=${placeholder "bin"}/bin"
     "INCLUDEDIR=${placeholder "dev"}/include"
     "PYTHON_INTERPRETER=${python.interpreter}"
+    "SERIALIZE_USE_EXPAT=True"
   ];
 
   buildInputs = [
     dbus
     dbus_cplusplus
-    glibmm_2_4
     libavc1394
     libconfig
     libiec61883
     libraw1394
-    libxmlxx3
+    expat
     python
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isGnu) [
