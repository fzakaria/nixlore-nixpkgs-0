From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linphonePackages.bc-mbedtls: init
Date: Wed, 15 Oct 2025 18:57:49 +0000
Message-ID: <452342.patch.6287acfde9bc@nixpkgs.nixlore.dev>
In-Reply-To: <452342@nixpkgs.nixlore.dev>
References: <452342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452342/commits/6287acfde9bcdfb565287d32a17dd63a30ab033f
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linphone/bc-mbedtls/default.nix           | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix
new file mode 100644
index 000000000000..ad08bf4996b5
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+
+  cmake,
+  ninja,
+  perl, # Project uses Perl for scripting and testing
+  python3,
+}:
+let
+  rev = "1d452d3852321cb55c07307cb506b25759134b76";
+in
+stdenv.mkDerivation {
+  pname = "mbedtls";
+  # taken from `ChangeLog`
+  version = "3.6.1-unstable-2025-08-11";
+
+  src = fetchFromGitLab {
+    inherit rev;
+
+    domain = "gitlab.linphone.org";
+    group = "BC";
+    owner = "public/external";
+    repo = "mbedtls";
+    sha256 = "sha256-jQpRn2F21sPKKAiaqsUvaKyuR80AnedG/hAyiNamKjc=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    perl
+    python3
+  ];
+
+  strictDeps = true;
+
+  # trivialautovarinit on clang causes test failures
+  hardeningDisable = lib.optional stdenv.cc.isClang "trivialautovarinit";
+
+  cmakeFlags = [
+    # tests don't compile, due to how BC sets up threading
+    "-DENABLE_TESTING=OFF"
+    "-DENABLE_PROGRAMS=OFF"
+
+    "-DUSE_SHARED_MBEDTLS_LIBRARY=${if stdenv.hostPlatform.isStatic then "off" else "on"}"
+
+    # Avoid a dependency on jsonschema and jinja2 by not generating source code
+    # using python. In releases, these generated files are already present in
+    # the repository and do not need to be regenerated. See:
+    # https://github.com/Mbed-TLS/mbedtls/releases/tag/v3.3.0 below "Requirement changes".
+    "-DGEN_FILES=off"
+  ];
+
+  # Parallel checking causes test failures
+  # https://github.com/Mbed-TLS/mbedtls/issues/4980
+  enableParallelChecking = false;
+
+  meta = {
+    homepage = "https://gitlab.linphone.org/BC/public/external/mbedtls";
+    changelog = "https://gitlab.linphone.org/BC/public/external/mbedtls/-/blob/${rev}/ChangeLog";
+    description = "Portable cryptographic and TLS library, formerly known as PolarSSL (Linphone fork)";
+    license = with lib.licenses; [
+      asl20 # or
+      gpl2Plus
+    ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ naxdy ];
+  };
+}
