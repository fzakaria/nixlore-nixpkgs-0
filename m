From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lm_sensors: fix configuration files being ignored
Date: Sat, 27 Dec 2025 06:28:26 +0000
Message-ID: <474508.patch.29193b5da136@nixpkgs.nixlore.dev>
In-Reply-To: <474508@nixpkgs.nixlore.dev>
References: <474508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474508/commits/29193b5da13665b4fd0ebe4584435c25adb3becf
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lm_sensors/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lm/lm_sensors/package.nix b/pkgs/by-name/lm/lm_sensors/package.nix
index 17af2f0afb8d..efac6381afa6 100644
--- a/pkgs/by-name/lm/lm_sensors/package.nix
+++ b/pkgs/by-name/lm/lm_sensors/package.nix
@@ -62,8 +62,6 @@ stdenv.mkDerivation {
     "SBINDIR=${placeholder "bin"}/bin"
     "INCLUDEDIR=${placeholder "dev"}/include"
     "MANDIR=${placeholder "man"}/share/man"
-    # This is a dependency of the library.
-    "ETCDIR=${placeholder "out"}/etc"
     "BUILD_SHARED_LIB=${if stdenv.hostPlatform.isStatic then "0" else "1"}"
     "BUILD_STATIC_LIB=${if stdenv.hostPlatform.isStatic then "1" else "0"}"
 
@@ -72,6 +70,10 @@ stdenv.mkDerivation {
   ]
   ++ lib.optional sensord "PROG_EXTRA=sensord";
 
+  installFlags = [
+    "ETCDIR=${placeholder "out"}/etc"
+  ];
+
   enableParallelBuilding = true;
 
   postInstall = ''
