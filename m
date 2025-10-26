From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stellarium: fix build with Qt 6.10
Date: Sun, 26 Oct 2025 11:01:12 +0000
Message-ID: <455785.patch.91b81ed32817@nixpkgs.nixlore.dev>
In-Reply-To: <455785@nixpkgs.nixlore.dev>
References: <455785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455785/commits/91b81ed32817b72b0d31f5931b4689cf81a7cbed
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/astronomy/stellarium/default.nix             | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/science/astronomy/stellarium/default.nix b/pkgs/applications/science/astronomy/stellarium/default.nix
index e883582bdcc8..d27236fbd049 100644
--- a/pkgs/applications/science/astronomy/stellarium/default.nix
+++ b/pkgs/applications/science/astronomy/stellarium/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   perl,
   wrapGAppsHook3,
@@ -37,6 +38,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-9uQ6u1+dSszmKG8eY6kSXhqsCPRGw6tulCTCrLByIxc=";
   };
 
+  # patch from fedora to allow building with Qt 6.10
+  patches = [
+    (fetchpatch2 {
+      url = "https://src.fedoraproject.org/rpms/stellarium/raw/27b05de4be4fa44630c38ffed7f19fe6297e0236/f/stellarium-fix-build-against-qt-6-10.patch";
+      hash = "sha256-VYGaXdokTGOK4pa6WBncdJiVmNQFCaFyRa9r3qXHvY0=";
+    })
+  ];
+
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace CMakeLists.txt \
       --replace-fail 'SET(CMAKE_INSTALL_PREFIX "''${PROJECT_BINARY_DIR}/Stellarium.app/Contents")' \
