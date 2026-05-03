From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/31] aprutil: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:22:55 +0000
Message-ID: <516135.patch.1ff704aebde7@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/1ff704aebde7fab41a7d490c3a8947f76ba2e938
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aprutil/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ap/aprutil/package.nix b/pkgs/by-name/ap/aprutil/package.nix
index 1426ed26556f..250d3602298c 100644
--- a/pkgs/by-name/ap/aprutil/package.nix
+++ b/pkgs/by-name/ap/aprutil/package.nix
@@ -87,9 +87,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Always replacing the link flag with a generic link flag seems to help though, so let's do that for now.
     lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
       substituteInPlace Makefile \
-        --replace "-ldb-6.9" "-ldb"
+        --replace-fail "-ldb-6.9" "-ldb"
       substituteInPlace apu-1-config \
-        --replace "-ldb-6.9" "-ldb"
+        --replace-fail "-ldb-6.9" "-ldb"
     '';
 
   propagatedBuildInputs = [
@@ -106,9 +106,9 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     for f in $out/lib/*.la $out/lib/apr-util-1/*.la $dev/bin/apu-1-config; do
       substituteInPlace $f \
-        --replace "${expat.dev}/lib" "${expat.out}/lib" \
-        --replace "${db.dev}/lib" "${db.out}/lib" \
-        --replace "${openssl.dev}/lib" "${lib.getLib openssl}/lib"
+        --replace-fail "${expat.dev}/lib" "${expat.out}/lib" \
+        --replace-fail "${db.dev}/lib" "${db.out}/lib" \
+        --replace-fail "${openssl.dev}/lib" "${lib.getLib openssl}/lib"
     done
 
     # Give apr1 access to sed for runtime invocations.
