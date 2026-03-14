From: "mugiwarix" <mugiwarix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] palera1n: init at 2.2.1-unstable-2026-01-17
Date: Sat, 14 Mar 2026 23:05:41 +0000
Message-ID: <499940.patch.ceff7f865f60@nixpkgs.nixlore.dev>
In-Reply-To: <499940@nixpkgs.nixlore.dev>
References: <499940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499940/commits/ceff7f865f60a2fcce96078fb43794b96d99e345
X-GitHub-Login: mugiwarix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Kilo Code (openai/gpt-5.6-sol)
---
 pkgs/by-name/pa/palera1n/package.nix | 135 +++++++++++++++++++++++++++
 1 file changed, 135 insertions(+)
 create mode 100644 pkgs/by-name/pa/palera1n/package.nix

diff --git a/pkgs/by-name/pa/palera1n/package.nix b/pkgs/by-name/pa/palera1n/package.nix
new file mode 100644
index 000000000000..49e52ca53ab4
--- /dev/null
+++ b/pkgs/by-name/pa/palera1n/package.nix
@@ -0,0 +1,135 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  git,
+  xz,
+  xxd,
+  libimobiledevice,
+  libimobiledevice-glue,
+  libirecovery,
+  libplist,
+  libusbmuxd,
+  libusb1,
+  mbedtls,
+  readline,
+  fetchFromGitHub,
+}:
+
+let
+  checkra1nVersion = "0.1337.3";
+  checkra1nNames = {
+    x86_64-linux = "linux-x86_64";
+    aarch64-linux = "linux-arm64";
+    i686-linux = "linux-x86";
+    armv7l-linux = "linux-armel";
+  };
+  checkra1nName = checkra1nNames.${stdenv.hostPlatform.system};
+  checkra1n = fetchurl {
+    url = "https://assets.checkra.in/downloads/preview/${checkra1nVersion}/checkra1n-${checkra1nName}";
+    sha256 = "sha256-UxVNh1lM9nxWZZ8kVH8bW7Uzb4TqWMLULyWnst+BqWQ=";
+  };
+  kpf = fetchurl {
+    url = "https://web.archive.org/web/20260305175557id_/https://cdn.nickchan.lol/palera1n/artifacts/kpf/iOS15/checkra1n-kpf-pongo";
+    sha256 = "sha256-EWKaBuDXYzED5AcdJglhnenVJTQNvACMps8K10l7wRg=";
+  };
+  ramdisk = fetchurl {
+    url = "https://web.archive.org/web/20260310113826id_/https://cdn.nickchan.lol/palera1n/c-rewrite/deps/ramdisk.dmg";
+    sha256 = "sha256-4ubbTpLGUk0KqRXBJP6WPW+mfefC+jO7jbnk7kVGa2w=";
+  };
+  binpack = fetchurl {
+    url = "https://web.archive.org/web/20260310113826id_/https://cdn.nickchan.lol/palera1n/c-rewrite/deps/binpack.dmg";
+    sha256 = "sha256-JmxGdlE5OOXHOLpOa/xsyUyuxXOSyWDM22cmA+uk1HY=";
+  };
+  pongo = fetchurl {
+    url = "https://web.archive.org/web/20260310113826id_/https://cdn.nickchan.lol/palera1n/artifacts/kpf/iOS15/Pongo.bin";
+    sha256 = "sha256-HE0LxY+MuWrH/xrLXl03E9PC7aLLexZNvPOEB9mR/qE=";
+  };
+  makeFlagsList = [
+    "CHECKRA1N_NAME=${checkra1nName}"
+  ];
+in
+stdenv.mkDerivation {
+  pname = "palera1n";
+  version = "2.2.1-unstable-2026-01-17";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "palera1n";
+    repo = "palera1n";
+    rev = "62e03acf81f7aaa5a7b3d4a25d08d0bef3731a05";
+    sha256 = "sha256-gcU94tZR6pMp37tB5FEK3KVEP3fYjcMQSEPaE8We7Hc=";
+  };
+
+  nativeBuildInputs = [
+    git
+    xz
+    xxd
+  ];
+  buildInputs = [
+    libimobiledevice
+    libimobiledevice-glue
+    libirecovery
+    libplist
+    libusbmuxd
+    libusb1
+    mbedtls
+    readline
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'CFLAGS += -isystem $(DEP)/include -I$(SRC)/include -I$(SRC) -D_XOPEN_SOURCE=500' \
+                'CFLAGS += -I$(SRC)/include -I$(SRC) -D_XOPEN_SOURCE=500' \
+      --replace-fail 'LIBS += $(DEP)/lib/libimobiledevice-1.0.a $(DEP)/lib/libirecovery-1.0.a $(DEP)/lib/libusbmuxd-2.0.a' \
+                'LIBS += -limobiledevice-1.0 -lirecovery-1.0 -lusbmuxd-2.0' \
+      --replace-fail 'LIBS += $(DEP)/lib/libimobiledevice-glue-1.0.a $(DEP)/lib/libplist-2.0.a -pthread -lm' \
+                'LIBS += -limobiledevice-glue-1.0 -lplist-2.0 -pthread -lm' \
+      --replace-fail 'LIBS += $(DEP)/lib/libmbedtls.a $(DEP)/lib/libmbedcrypto.a $(DEP)/lib/libmbedx509.a $(DEP)/lib/libreadline.a' \
+                'LIBS += -lmbedtls -lmbedcrypto -lmbedx509 -lreadline' \
+      --replace-fail 'LDFLAGS += -static -no-pie' 'LDFLAGS +='
+    substituteInPlace src/Makefile \
+      --replace-fail 'LIBS += $(DEP)/lib/libusb-1.0.a' 'LIBS += -lusb-1.0'
+  '';
+
+  preBuild = ''
+    mkdir -p src/resources
+    cp ${checkra1n} src/resources/checkra1n-${checkra1nName}
+    cp ${checkra1n} src/resources/checkra1n-macos
+    cp ${kpf} src/resources/checkra1n-kpf-pongo
+    cp ${ramdisk} src/resources/ramdisk.dmg
+    cp ${binpack} src/resources/binpack.dmg
+    cp ${pongo} src/resources/Pongo.bin
+    chmod 755 src/resources/checkra1n-${checkra1nName}
+    chmod 755 src/resources/checkra1n-macos
+  '';
+
+  makeFlags = makeFlagsList;
+
+  buildPhase = ''
+    runHook preBuild
+    make ${lib.escapeShellArgs makeFlagsList} -o download-deps
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    install -Dm755 src/palera1n $out/bin/palera1n
+  '';
+
+  meta = {
+    description = "Jailbreak for A8 through A11, T2 devices, on iOS/iPadOS/tvOS 15.0+";
+    homepage = "https://palera.in";
+    license = lib.licenses.mit;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "i686-linux"
+      "armv7l-linux"
+    ];
+    mainProgram = "palera1n";
+    maintainers = [ lib.maintainers.mugiwarix ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
