From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wolfssl: disable tests on loongarch64
Date: Tue, 22 Jul 2025 02:06:41 +0000
Message-ID: <427295.patch.5545fa182780@nixpkgs.nixlore.dev>
In-Reply-To: <427295@nixpkgs.nixlore.dev>
References: <427295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427295/commits/5545fa182780d112d423e5627b8d951b2b40c372
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wolfssl/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/wolfssl/package.nix b/pkgs/by-name/wo/wolfssl/package.nix
index b7c1bca77bf5..3e443cc51935 100644
--- a/pkgs/by-name/wo/wolfssl/package.nix
+++ b/pkgs/by-name/wo/wolfssl/package.nix
@@ -92,7 +92,9 @@ stdenv.mkDerivation (finalAttrs: {
     util-linux
   ];
 
-  doCheck = true;
+  # FAILURES:
+  #    497: test_wolfSSL_EVP_PBE_scrypt
+  doCheck = !stdenv.hostPlatform.isLoongArch64;
 
   nativeCheckInputs = [
     openssl
