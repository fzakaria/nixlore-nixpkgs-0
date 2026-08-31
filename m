From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hdrhistogram_c: enable strictDeps
Date: Mon, 31 Aug 2026 09:46:21 +0000
Message-ID: <558325.patch.9169e8901f76@nixpkgs.nixlore.dev>
In-Reply-To: <558325@nixpkgs.nixlore.dev>
References: <558325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558325/commits/9169e8901f7635b895ee5612ef4f2152fce9e7d4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdrhistogram_c/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hd/hdrhistogram_c/package.nix b/pkgs/by-name/hd/hdrhistogram_c/package.nix
index 4c0f3a16cfeb..84267d6cbe59 100644
--- a/pkgs/by-name/hd/hdrhistogram_c/package.nix
+++ b/pkgs/by-name/hd/hdrhistogram_c/package.nix
@@ -26,11 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
     ./no-avx2-i386.patch
   ];
 
-  buildInputs = [ zlib ];
   nativeBuildInputs = [
     cmake
     validatePkgConfig
   ];
+  buildInputs = [ zlib ];
+
+  strictDeps = true;
 
   cmakeFlags = lib.optionals stdenv.hostPlatform.isStatic [
     (lib.cmakeBool "HDR_HISTOGRAM_BUILD_SHARED" false)
