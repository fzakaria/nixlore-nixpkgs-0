From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] adios2: use upstream GoogleTest.cmake
Date: Fri, 21 Nov 2025 15:43:14 +0000
Message-ID: <463788.patch.030b62864798@nixpkgs.nixlore.dev>
In-Reply-To: <463788@nixpkgs.nixlore.dev>
References: <463788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463788/commits/030b6286479878974c46eaf906645644837b79f3
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adios2/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ad/adios2/package.nix b/pkgs/by-name/ad/adios2/package.nix
index c21b2f9bb273..4daa1f6bce21 100644
--- a/pkgs/by-name/ad/adios2/package.nix
+++ b/pkgs/by-name/ad/adios2/package.nix
@@ -64,6 +64,11 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     chmod +x cmake/install/post/adios2-config.pre.sh.in
     patchShebangs cmake/install/post/{generate-adios2-config,adios2-config.pre}.sh.in
+
+    # use upstream GoogleTest.cmake
+    # see https://github.com/ornladios/ADIOS2/issues/4659
+    substituteInPlace cmake/GoogleTest.cmake \
+      --replace-fail 'CMAKE_VERSION VERSION_LESS 4' 'TRUE'
   '';
 
   nativeBuildInputs = [
