From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: drop obsolete async_posix.h musl patch
Date: Wed, 02 Dec 2026 22:58:35 +0000
Message-ID: <596843.patch.654e9c446b0b@nixpkgs.nixlore.dev>
In-Reply-To: <596843@nixpkgs.nixlore.dev>
References: <596843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596843/commits/654e9c446b0bf1859ca70bccd3cadf7635c020fe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSSL 3.0+ already gates ASYNC_POSIX on _POSIX_VERSION < 200809L ||
defined(__GLIBC__) (later also || defined(__FreeBSD__)), and OpenSSL
4.0+ merged async_posix.h into crypto/async/async_local.h with the
same guard. Since musl defines _POSIX_VERSION as 200809L, ASYNC_POSIX
is already disabled on musl without this substituteInPlace workaround,
which broke OpenSSL 4.x builds when crypto/async/arch/async_posix.h was
removed.

(cherry picked from commit 454d558ac8513cfa3f80557ce2e9eb332dcf119b)
---
 pkgs/development/libraries/openssl/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index c96e3f014f7c..1d6e584b2f1e 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -66,11 +66,6 @@ let
       + ''
         substituteInPlace config --replace '/usr/bin/env' '${buildPackages.coreutils}/bin/env'
       ''
-      + lib.optionalString stdenv.hostPlatform.isMusl ''
-        substituteInPlace crypto/async/arch/async_posix.h \
-          --replace '!defined(__ANDROID__) && !defined(__OpenBSD__)' \
-                    '!defined(__ANDROID__) && !defined(__OpenBSD__) && 0'
-      ''
       # Move ENGINESDIR into OPENSSLDIR for static builds, in order to move
       # it to the separate etc output.
       + lib.optionalString static ''
