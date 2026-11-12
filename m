From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] linphonePackages.bc-mbedtls: drop
Date: Thu, 12 Nov 2026 16:19:52 +0000
Message-ID: <587260.patch.8e6bb82bfcaf@nixpkgs.nixlore.dev>
In-Reply-To: <587260@nixpkgs.nixlore.dev>
References: <587260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587260/commits/8e6bb82bfcafe5d753272c71ca123364c7d60eee
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linphone/bc-mbedtls/default.nix           | 92 -------------------
 1 file changed, 92 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix
deleted file mode 100644
index 9bd27cf4dc14..000000000000
--- a/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  fetchpatch,
-
-  cmake,
-  ninja,
-  perl, # Project uses Perl for scripting and testing
-  python3,
-}:
-let
-  rev = "1d452d3852321cb55c07307cb506b25759134b76";
-in
-stdenv.mkDerivation {
-  pname = "mbedtls";
-  # taken from `ChangeLog`
-  version = "3.6.1-unstable-2025-08-11";
-
-  src = fetchFromGitLab {
-    inherit rev;
-
-    domain = "gitlab.linphone.org";
-    group = "BC";
-    owner = "public/external";
-    repo = "mbedtls";
-    hash = "sha256-jQpRn2F21sPKKAiaqsUvaKyuR80AnedG/hAyiNamKjc=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # Fix build with gcc15
-    # https://www.github.com/Mbed-TLS/mbedtls/pull/10215
-    (fetchpatch {
-      name = "linphone-mbedtls-fix-unterminated-string-initialization.patch";
-      url = "https://github.com/Mbed-TLS/mbedtls/commit/d593c54b3cbfc3c806476a725e7d82763da0da9e.patch";
-      hash = "sha256-hh2cGzL75fEqlFNhEyL2fI9qsBW2Eq43DdWFD9qLsKE=";
-      excludes = [ "ChangeLog.d/unterminated-string-initialization.txt" ];
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    perl
-    python3
-  ];
-
-  strictDeps = true;
-
-  # trivialautovarinit on clang causes test failures
-  hardeningDisable = lib.optional stdenv.cc.isClang "trivialautovarinit";
-
-  cmakeFlags = [
-    # tests don't compile, due to how BC sets up threading
-    "-DENABLE_TESTING=OFF"
-    "-DENABLE_PROGRAMS=OFF"
-
-    "-DUSE_SHARED_MBEDTLS_LIBRARY=${if stdenv.hostPlatform.isStatic then "off" else "on"}"
-
-    # Avoid a dependency on jsonschema and jinja2 by not generating source code
-    # using python. In releases, these generated files are already present in
-    # the repository and do not need to be regenerated. See:
-    # https://github.com/Mbed-TLS/mbedtls/releases/tag/v3.3.0 below "Requirement changes".
-    "-DGEN_FILES=off"
-  ];
-
-  # Parallel checking causes test failures
-  # https://github.com/Mbed-TLS/mbedtls/issues/4980
-  enableParallelChecking = false;
-
-  meta = {
-    homepage = "https://gitlab.linphone.org/BC/public/external/mbedtls";
-    changelog = "https://gitlab.linphone.org/BC/public/external/mbedtls/-/blob/${rev}/ChangeLog";
-    description = "Portable cryptographic and TLS library, formerly known as PolarSSL (Linphone fork)";
-    license =
-      with lib.licenses;
-      OR [
-        asl20
-        gpl2Plus
-      ];
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ naxdy ];
-    knownVulnerabilities = [
-      ''
-        bc-mbedtls is a fork of mbedtls 3.6.1, which does not keep up with security fixes in mainline mbedtls.
-        mbedtls 3.6.1 was released 2024-08-30, with the linphone fork receiving a total of 10 commits since, most of which build fixes rather than security fixes.
-        For more information of potential security issues of such ancient mbedtls, see https://nvd.nist.gov/vuln/search?cpeFilterMode=cpe&cpeName=cpe:2.3:a:arm:mbed_tls:3.6.1:*:*:*:*:*:*:*
-      ''
-    ];
-  };
-}
