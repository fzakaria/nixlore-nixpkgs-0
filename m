From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libfprint-2-tod1-broadcom-cv3plus: init at 6.3.299-6.3.040.0
Date: Wed, 07 Jan 2026 20:33:39 +0000
Message-ID: <477859.patch.77176a730687@nixpkgs.nixlore.dev>
In-Reply-To: <477859@nixpkgs.nixlore.dev>
References: <477859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477859/commits/77176a7306879ff81d7c7567e38eab58eb0c761f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 965e4b4aebc6df83218ede4eb3c43f79e46a8685)
---
 .../package.nix                               | 91 +++++++++++++++++++
 .../wrapper-lib.c                             | 23 +++++
 2 files changed, 114 insertions(+)
 create mode 100644 pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
 create mode 100644 pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/wrapper-lib.c

diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
new file mode 100644
index 000000000000..623c2ad82f99
--- /dev/null
+++ b/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
@@ -0,0 +1,91 @@
+{
+  autoPatchelfHook,
+  fetchgit,
+  lib,
+  libfprint-tod,
+  openssl,
+  patchelfUnstable,
+  stdenv,
+}:
+
+let
+  pname = "libfprint-2-tod1-broadcom-cv3plus";
+  version = "6.3.299-6.3.040.0";
+
+  src = fetchgit {
+    url = "git://git.launchpad.net/~oem-solutions-engineers/pc-enablement/+git/libfprint-2-tod1-broadcom-cv3plus/";
+    branchName = "ubuntu/latest";
+    rev = "ac7a8ab2318216e603c8c23b279bbad28a301d3";
+    hash = "sha256-4JwoUuvskj8GqTUQpKBECCL+jkSfxpaukqRTTVTmSLk=";
+  };
+
+  wrapperLibName = "wrapper-lib.so";
+  wrapperLibSource = "wrapper-lib.c";
+
+  # wraps `fopen()` for finding firmware files
+  wrapperLib = stdenv.mkDerivation {
+    pname = "${pname}-wrapper-lib";
+    inherit version;
+
+    src = builtins.path {
+      name = "${pname}-wrapper-lib-source";
+      path = ./.;
+      filter = path: type: baseNameOf path == wrapperLibSource;
+    };
+
+    postPatch = ''
+      substitute ${wrapperLibSource} lib.c \
+        --subst-var-by to "${src}/var/lib/fprint/.broadcomCv3plusFW"
+      cc -fPIC -shared lib.c -o ${wrapperLibName}
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      install -D -t $out/lib ${wrapperLibName}
+      runHook postInstall
+    '';
+  };
+in
+stdenv.mkDerivation {
+  inherit src pname version;
+
+  buildInputs = [
+    libfprint-tod
+    openssl
+    wrapperLib
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    patchelfUnstable # have to use patchelfUnstable to support --rename-dynamic-symbols
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D -t "$out/lib/libfprint-2/tod-1/" -m 644 -v usr/lib/x86_64-linux-gnu/libfprint-2/tod-1/libfprint-2-tod-1-broadcom-cv3plus.so
+    install -D -t "$out/lib/udev/rules.d/"      -m 644 -v lib/udev/rules.d/60-libfprint-2-device-broadcom-cv3plus.rules
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    echo fopen64 fopen_wrapper > fopen_name_map
+    patchelf \
+      --rename-dynamic-symbols fopen_name_map \
+      --add-needed ${wrapperLibName} \
+      "$out/lib/libfprint-2/tod-1/libfprint-2-tod-1-broadcom-cv3plus.so"
+  '';
+
+  passthru.driverPath = "/lib/libfprint-2/tod-1";
+
+  meta = with lib; {
+    description = "Broadcom driver module for libfprint-2-tod Touch OEM Driver for Dell ControlVault v3+";
+    homepage = "https://git.launchpad.net/~oem-solutions-engineers/pc-enablement/+git/libfprint-2-tod1-broadcom-cv3plus/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [
+      aionescu
+      pitkling
+    ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/wrapper-lib.c b/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/wrapper-lib.c
new file mode 100644
index 000000000000..100a85cc1334
--- /dev/null
+++ b/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/wrapper-lib.c
@@ -0,0 +1,23 @@
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+static const char from[] =  "/var/lib/fprint/.broadcomCv3plusFW";
+static const char to[]   = "@to@";
+
+FILE* fopen_wrapper(const char* fn, const char* mode) {
+    size_t fn_len = strlen(fn);
+    size_t from_len = strlen(from);
+    if (fn_len > from_len && memcmp(fn, from, from_len) == 0) {
+        size_t to_len = strlen(to);
+        char* rewritten = calloc(fn_len + (to_len - from_len) + 1, 1);
+        memcpy(rewritten, to, to_len);
+        memcpy(rewritten + to_len, fn + from_len, fn_len - from_len);
+
+        printf("fopen_wrapper.c: Replacing path '%s' with '%s'\n", fn, rewritten);
+        FILE* result = fopen(rewritten, mode);
+        free(rewritten);
+        return result;
+    }
+    return fopen(fn, mode);
+}
