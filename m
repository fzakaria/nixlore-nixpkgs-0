From: "Nader Hajlaoui" <hajlaoui.nader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] crcpp: 1.2.1.0 -> 1.2.3.0
Date: Sat, 17 Oct 2026 09:05:23 +0000
Message-ID: <575191.patch.15a20a83b416@nixpkgs.nixlore.dev>
In-Reply-To: <575191@nixpkgs.nixlore.dev>
References: <575191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575191/commits/15a20a83b416c1fc5036fb3ae1d79778eb59f441
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crcpp/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crcpp/package.nix b/pkgs/by-name/cr/crcpp/package.nix
index 422c6a7fc45f..3c7aca994162 100644
--- a/pkgs/by-name/cr/crcpp/package.nix
+++ b/pkgs/by-name/cr/crcpp/package.nix
@@ -7,15 +7,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "crcpp";
-  version = "1.2.1.0";
+  version = "1.2.3.0";
 
   src = fetchFromGitHub {
     owner = "d-bahr";
     repo = "CRCpp";
-    rev = "release-${finalAttrs.version}";
-    sha256 = "sha256-9oAG2MCeSsgA9x1mSU+xiKHUlUuPndIqQJnkrItgsAA=";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-kzTNmVxN7iJ+fNS65g9UFvwtHUPntGa94bVqIr94aCE=";
   };
 
+  # https://github.com/NixOS/nixpkgs/issues/144170
+  postPatch = ''
+    substituteInPlace cmake/CRCpp.pc.in \
+      --replace-fail 'includedir=''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@' 'includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@'
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   doCheck = true;
