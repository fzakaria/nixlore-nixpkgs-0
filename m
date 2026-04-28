From: "Daniel Goertzen" <daniel.goertzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aws-lc-fips-recommended: init at 3.3.0
Date: Tue, 28 Apr 2026 15:40:53 +0000
Message-ID: <514445.patch.a7f277d3dc77@nixpkgs.nixlore.dev>
In-Reply-To: <514445@nixpkgs.nixlore.dev>
References: <514445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514445/commits/a7f277d3dc77f4788ae17eebc4905a848243327e
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracks the latest AWS-LC-FIPS release. Not yet NIST-validated but
addresses CVEs in the validated track. Same NIST security policy
build procedure as the validated variant.

updateScript filters git tags to AWS-LC-FIPS-* releases, ignoring
mainline aws-lc tags (vX.Y.Z).

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 .../aw/aws-lc-fips-recommended/package.nix    | 100 ++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/aw/aws-lc-fips-recommended/package.nix

diff --git a/pkgs/by-name/aw/aws-lc-fips-recommended/package.nix b/pkgs/by-name/aw/aws-lc-fips-recommended/package.nix
new file mode 100644
index 000000000000..6563fcec5593
--- /dev/null
+++ b/pkgs/by-name/aw/aws-lc-fips-recommended/package.nix
@@ -0,0 +1,100 @@
+# AWS-LC FIPS recommended build
+#
+# This packages tracks the latest AWS-LC-FIPS release.  It is "recommended" in
+# the sense that it addresses known CVEs and bugs, but it may not have formal NIST
+# FIPS 140-3 validation.
+#
+# See AWS-LC FIPS module status at
+# https://github.com/aws/aws-lc/blob/main/crypto/fipsmodule/FIPS.md
+#
+# The build instruction from security policy documents are followed as closely as is practical.
+#
+{ lib
+, clangStdenv  # FIPS delocator tool expects clang
+, cmakeMinimal
+, fetchurl
+, unzip
+, gnumake
+, go
+, perl
+, nix-update-script
+, useSharedLibraries ? !clangStdenv.hostPlatform.isStatic
+}:
+
+let
+  version = "3.3.0";
+  tag = "AWS-LC-FIPS-${version}";
+in
+clangStdenv.mkDerivation {
+  pname = "aws-lc-fips";
+  inherit version;
+
+  # Use fetchurl with zip so that hash correlates to hash from security policy documents.
+  src = fetchurl {
+    url = "https://github.com/aws/aws-lc/archive/refs/tags/${tag}.zip";
+    hash = "sha256-b5N1aHdQYa7O2Mm/8pXz10Xm+iI102cJ1PXrSFLLr7A=";
+  };
+
+  sourceRoot = "aws-lc-${tag}";
+
+  unpackPhase = ''
+    runHook preUnpack
+    unzip $src
+    runHook postUnpack
+  '';
+
+  outputs = [ "out" "bin" "dev" ];
+
+  nativeBuildInputs = [ cmakeMinimal gnumake go perl unzip ];
+
+  # Per NIST security policy:
+  # Dynamic: cmake -DFIPS=1 -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=1 ..
+  # Static:  cmake -DFIPS=1 ..
+  cmakeFlags = [
+    "-DFIPS=1"
+  ] ++ lib.optionals useSharedLibraries [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DBUILD_SHARED_LIBS=1"
+  ];
+
+  postFixup = ''
+    for f in $out/lib/crypto/cmake/*/crypto-targets.cmake; do
+      substituteInPlace "$f" \
+        --replace-fail 'INTERFACE_INCLUDE_DIRECTORIES "''${_IMPORT_PREFIX}/include"' 'INTERFACE_INCLUDE_DIRECTORIES ""'
+    done
+  '';
+
+  hardeningDisable = [ "fortify" ];
+
+  env = {
+    # No GOFLAGS - let Go use its default behavior (the vendor dir in 3.3.0 is incomplete)
+    GOPROXY = "off";
+    GOCACHE = "/tmp/go-cache";
+    NIX_CFLAGS_COMPILE = "-Wno-error=cast-function-type-mismatch";
+  };
+
+  passthru = {
+    inherit useSharedLibraries;
+    validated = false;
+    # Filters git tags to FIPS releases only, ignoring mainline aws-lc tags (vX.Y.Z).
+    # `--url` is explicit because `src` uses fetchurl; without it nix-update
+    # may fail to locate the upstream repo for tag enumeration.
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--url"
+        "https://github.com/aws/aws-lc"
+        "--version-regex"
+        "AWS-LC-FIPS-(.*)"
+      ];
+    };
+  };
+
+  meta = {
+    description = "AWS-LC cryptographic library (FIPS recommended)";
+    homepage = "https://github.com/aws/aws-lc";
+    license = [ lib.licenses.asl20 lib.licenses.isc ];
+    maintainers = [ lib.maintainers.goertzenator ];
+    platforms = lib.platforms.unix;
+    mainProgram = "bssl";
+  };
+}
