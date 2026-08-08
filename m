From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libp11: add a test for the default PKCS#11 module
Date: Sat, 08 Aug 2026 23:54:17 +0000
Message-ID: <550646.patch.6e65a5777992@nixpkgs.nixlore.dev>
In-Reply-To: <550646@nixpkgs.nixlore.dev>
References: <550646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550646/commits/6e65a57779925b8fe04a405e3e4e9cf69efa4a7c
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libp11/package.nix | 32 +++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libp11/package.nix b/pkgs/by-name/li/libp11/package.nix
index 3f16204b2c29..62d90524f21a 100644
--- a/pkgs/by-name/li/libp11/package.nix
+++ b/pkgs/by-name/li/libp11/package.nix
@@ -7,6 +7,8 @@
   pkg-config,
   openssl,
   p11-kit,
+  runCommand,
+  libp11,
 }:
 
 stdenv.mkDerivation rec {
@@ -41,7 +43,35 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  passthru = { inherit openssl; };
+  passthru = {
+    inherit openssl;
+
+    tests.default-pkcs11-module =
+      runCommand "libp11-default-pkcs11-module" { nativeBuildInputs = [ (lib.getBin openssl) ]; }
+        ''
+          # The default module path is baked into both the engine and the provider.
+          grep -q "${lib.getLib p11-kit}/lib/p11-kit-proxy.so" ${libp11}/lib/engines/pkcs11.so
+          grep -q "${lib.getLib p11-kit}/lib/p11-kit-proxy.so" ${libp11}/lib/ossl-module/pkcs11prov.so
+
+          export OPENSSL_ENGINES=${libp11}/lib/engines
+          openssl engine -t pkcs11 | grep -F "[ available ]"
+
+          # Loading a key forces the engine to load its PKCS#11 module.
+          # No token is present in the sandbox, so the command fails either way;
+          # assert that the failure is a key lookup failure (the p11-kit proxy
+          # loaded, with zero modules configured) and not a module load failure.
+          openssl pkeyutl -engine pkcs11 -keyform engine \
+            -inkey "pkcs11:object=missing" -sign 2>stderr.log || true
+          cat stderr.log
+          grep -qF "Could not find private key" stderr.log
+          if grep -qF "Unable to load PKCS#11 module" stderr.log; then
+            echo "the pkcs11 engine failed to load its default PKCS#11 module" >&2
+            exit 1
+          fi
+
+          touch $out
+        '';
+  };
 
   meta = {
     description = "Small layer on top of PKCS#11 API to make PKCS#11 implementations easier";
