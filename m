From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intel-compute-runtime-legacy1: don't link with ld.gold
Date: Fri, 11 Dec 2026 01:18:58 +0000
Message-ID: <600578.patch.4dfdb1df93c4@nixpkgs.nixlore.dev>
In-Reply-To: <600578@nixpkgs.nixlore.dev>
References: <600578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600578/commits/4dfdb1df93c4cc714060bf2ac162d52569a81432
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix b/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
index f6a087f79084..94bb30689e9e 100644
--- a/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
@@ -58,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     # The install script assumes this path is relative to CMAKE_INSTALL_PREFIX
     "-DCMAKE_INSTALL_LIBDIR=lib"
     (cmakeBool "NEO_LEGACY_PLATFORMS_SUPPORT" true)
+    (cmakeBool "NEO_DISABLE_LD_GOLD" true)
   ];
 
   outputs = [
