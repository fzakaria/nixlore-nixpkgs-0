From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cp2k: ensure sirius 7.12.0 compatibility
Date: Fri, 16 Oct 2026 13:36:55 +0000
Message-ID: <574846.patch.de5a0443ab16@nixpkgs.nixlore.dev>
In-Reply-To: <574846@nixpkgs.nixlore.dev>
References: <574846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574846/commits/de5a0443ab167410e3f5c823dbe74e1289369ddb
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cp2k/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cp/cp2k/package.nix b/pkgs/by-name/cp/cp2k/package.nix
index 6190c7d294a2..0f4533499cb4 100644
--- a/pkgs/by-name/cp/cp2k/package.nix
+++ b/pkgs/by-name/cp/cp2k/package.nix
@@ -152,6 +152,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Fix pkg-config path generation
     ./pkgconfig.patch
+
+    # SIRIUS 7.12 removed the call_fftw_fin argument from sirius_finalize()
+    ./sirius-7.12-finalize-api.patch
   ];
 
   nativeBuildInputs = [
