From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] subconverter: init at 0.9.0-unstable-2026-02-27
Date: Fri, 19 Dec 2025 22:54:16 +0000
Message-ID: <472539.patch.b171533ebde4@nixpkgs.nixlore.dev>
In-Reply-To: <472539@nixpkgs.nixlore.dev>
References: <472539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472539/commits/b171533ebde42c5f8ac93f2e73e9b01d7c3cfb60
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subconverter/package.nix | 110 +++++++++++++++++++++++
 1 file changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/su/subconverter/package.nix

diff --git a/pkgs/by-name/su/subconverter/package.nix b/pkgs/by-name/su/subconverter/package.nix
new file mode 100644
index 000000000000..ae813a06e62c
--- /dev/null
+++ b/pkgs/by-name/su/subconverter/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  cmake,
+  pkg-config,
+  nix-update-script,
+
+  curl,
+  libcron,
+  pcre2,
+  quickjs,
+  quickjspp,
+  rapidjson,
+  toml11,
+  yaml-cpp,
+  howard-hinnant-date,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "subconverter";
+  version = "0.9.0-unstable-2026-02-27";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "tindy2013";
+    repo = "subconverter";
+    rev = "5b8d3af0d7b659e3ff6029560e4a6811538a9c21";
+    hash = "sha256-gfzjH/KtgcfESv3SjJSRsx6GmoDbhjfPI7B9NdfyV9o=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/main.cpp \
+      --replace-fail 'setcd(prgpath);' '// setcd(prgpath); read-only nix store'
+  '';
+
+  outputs = [
+    "out"
+    "data"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    curl
+    toml11
+    yaml-cpp
+    pcre2
+    quickjs
+    quickjspp
+    libcron
+    rapidjson
+    howard-hinnant-date
+  ];
+
+  # Fix link error by aliasing the unhandled promise API to the legacy symbol.
+  #   undefined reference to `JS_SetHostUnhandledPromiseRejectionTracker'
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DJS_SetHostUnhandledPromiseRejectionTracker=JS_SetHostPromiseRejectionTracker")
+  ];
+
+  # to fix `realpath` buffer overflow detection crash
+  hardeningDisable = [ "fortify" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 subconverter $out/bin/subconverter
+    cp -r $src/base $data
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Utility to convert between various subscription format";
+    longDescription = ''
+      Subconverter is a tool to convert between various subscription formats.
+
+      Note:
+      Unlike the upstream releases, this package does not include
+      configuration files alongside the binary in the read-only Nix store.
+      It runs in your current working directory.
+
+      To run subconverter properly, prepare a working directory with
+      the configuration files.
+
+      ```bash
+      mkdir -p ~/subconverter && cd ~/subconverter
+
+      # Copy default assets
+      cp -r $(nix-build '<nixpkgs>' -A subconverter.data --no-out-link)/* .
+      chmod -R +w .
+
+      subconverter
+      ```
+    '';
+    homepage = "https://github.com/tindy2013/subconverter";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    mainProgram = "subconverter";
+    platforms = lib.platforms.linux;
+  };
+})
