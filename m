From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bearssl: drop
Date: Sat, 17 Oct 2026 08:00:59 +0000
Message-ID: <575167.patch.44a724186b80@nixpkgs.nixlore.dev>
In-Reply-To: <575167@nixpkgs.nixlore.dev>
References: <575167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575167/commits/44a724186b80c122d46c13cb984cc8d16e35c0b7
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bearssl/package.nix | 72 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 72 deletions(-)
 delete mode 100644 pkgs/by-name/be/bearssl/package.nix

diff --git a/pkgs/by-name/be/bearssl/package.nix b/pkgs/by-name/be/bearssl/package.nix
deleted file mode 100644
index 9ef2b68e41a8..000000000000
--- a/pkgs/by-name/be/bearssl/package.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "bearssl";
-  version = "0.6";
-
-  src = fetchurl {
-    url = "https://www.bearssl.org/bearssl-${finalAttrs.version}.tar.gz";
-    sha256 = "057zhgy9w4y8z2996r0pq5k2k39lpvmmvz4df8db8qa9f6hvn1b7";
-  };
-
-  outputs = [
-    "bin"
-    "lib"
-    "dev"
-    "out"
-  ];
-
-  enableParallelBuilding = true;
-
-  makeFlags = [
-    "AR=${stdenv.cc.targetPrefix}ar"
-    "CC=${stdenv.cc.targetPrefix}cc"
-    "LD=${stdenv.cc.targetPrefix}cc"
-    "LDDLL=${stdenv.cc.targetPrefix}cc"
-  ]
-  ++ lib.optional stdenv.hostPlatform.isStatic "DLL=no";
-
-  installPhase = ''
-    runHook preInstall
-    install -D build/brssl $bin/brssl
-    install -D build/testcrypto $bin/testcrypto
-    install -Dm644 -t $lib/lib build/libbearssl.*
-    install -Dm644 -t $dev/include inc/*.h
-    touch $out
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://www.bearssl.org/";
-    description = "Implementation of the SSL/TLS protocol written in C";
-    longDescription = ''
-      BearSSL is an implementation of the SSL/TLS protocol (RFC 5246)
-      written in C. It aims at offering the following features:
-
-      * Be correct and secure. In particular, insecure protocol versions and
-        choices of algorithms are not supported, by design; cryptographic
-        algorithm implementations are constant-time by default.
-
-      * Be small, both in RAM and code footprint. For instance, a minimal
-        server implementation may fit in about 20 kilobytes of compiled code
-        and 25 kilobytes of RAM.
-
-      * Be highly portable. BearSSL targets not only “big” operating systems
-        like Linux and Windows, but also small embedded systems and even
-        special contexts like bootstrap code.
-
-      * Be feature-rich and extensible. SSL/TLS has many defined cipher
-        suites and extensions; BearSSL should implement most of them, and
-        allow extra algorithm implementations to be added afterwards,
-        possibly from third parties.
-    '';
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1c703c876936..b14ea575efb0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -406,6 +406,7 @@ mapAliases {
   bcompare4 = throw "'bcompare4' has been removed due to outdated KF5 dependencies"; # Added 2025-05-01
   bctoolbox = throw "'bctoolbox' has been moved to 'linphonePackages.bctoolbox'"; # Added 2025-09-20
   bcunit = throw "'bcunit' has been moved to 'linphonePackages.bcunit'"; # Added 2025-09-20
+  bearssl = throw "'bearssl' has been removed, as it is unmaintained"; # Added 2026-10-17
   beets-unstable = throw "beets-unstable has been removed in favor of beets since upstream is releasing versions frequently nowadays"; # Added 2025-10-16
   beetsPackages = throw "beetsPackages were replaced with python3.pkgs.beets- prefixed attributes, and top-level beets* attributes"; # Added 2025-10-16
   belcard = throw "'belcard' has been moved to 'linphonePackages.belcard'"; # Added 2025-09-20
