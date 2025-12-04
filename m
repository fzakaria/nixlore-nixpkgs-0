From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libtsm: 4.0.2 -> 4.3.0
Date: Thu, 04 Dec 2025 13:44:42 +0000
Message-ID: <467831.patch.1985024b9e30@nixpkgs.nixlore.dev>
In-Reply-To: <467831@nixpkgs.nixlore.dev>
References: <467831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467831/commits/1985024b9e30dd5d0d06f30895400f4266d1e4b2
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtsm/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libtsm/package.nix b/pkgs/by-name/li/libtsm/package.nix
index df7e70171bec..bbb06fdfa8a9 100644
--- a/pkgs/by-name/li/libtsm/package.nix
+++ b/pkgs/by-name/li/libtsm/package.nix
@@ -3,25 +3,31 @@
   stdenv,
   fetchFromGitHub,
   libxkbcommon,
+  check,
   pkg-config,
-  cmake,
+  meson,
+  ninja,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libtsm";
-  version = "4.0.2-unstable-2023-12-24";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "Aetf";
     repo = "libtsm";
-    rev = "69922bde02c7af83b4d48a414cc6036af7388626";
-    sha256 = "sha256-Rug3OWSbbiIivItULPNNptClIZ/PrXdQeUypAAxrUY8=";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-xAMQOACyXfh3HhsX44mzGBsR6vqjv0uTRwc5ePfPPls=";
   };
 
-  buildInputs = [ libxkbcommon ];
+  buildInputs = [
+    libxkbcommon
+    check
+  ];
 
   nativeBuildInputs = [
-    cmake
+    meson
+    ninja
     pkg-config
   ];
 
@@ -32,4 +38,4 @@ stdenv.mkDerivation {
     maintainers = [ ];
     platforms = platforms.linux;
   };
-}
+})
