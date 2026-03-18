From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: disable afalgeng on RISC-V
Date: Wed, 18 Mar 2026 16:05:12 +0000
Message-ID: <501061.patch.a7873e6d0efc@nixpkgs.nixlore.dev>
In-Reply-To: <501061@nixpkgs.nixlore.dev>
References: <501061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501061/commits/a7873e6d0efcdcdeb9a0bdb9851d997f457dafa6
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The afalg engine test fails on RISC-V because io_setup is not
available in the build sandbox. OpenSSL's own CI passes no-afalgeng
for RISC-V cross-compiles.

https://github.com/openssl/openssl/issues/1685
---
 pkgs/development/libraries/openssl/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 065101e2ee5a..6707d4f1fce6 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -218,7 +218,9 @@ let
       # We select KTLS here instead of the configure-time detection (which we patch out).
       # KTLS should work on FreeBSD 13+ as well, so we could enable it if someone tests it.
       ++ lib.optional (lib.versionAtLeast version "3.0.0" && enableKTLS) "enable-ktls"
-      ++ lib.optional (lib.versionAtLeast version "1.1.1" && stdenv.hostPlatform.isAarch64) "no-afalgeng"
+      ++ lib.optional (
+        lib.versionAtLeast version "1.1.1" && (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV)
+      ) "no-afalgeng"
       # OpenSSL needs a specific `no-shared` configure flag.
       # See https://wiki.openssl.org/index.php/Compilation_and_Installation#Configure_Options
       # for a comprehensive list of configuration options.
