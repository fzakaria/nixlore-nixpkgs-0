From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libjpeg-tools: init at 1.71
Date: Sun, 17 Aug 2025 21:04:20 +0000
Message-ID: <434557.patch.2aa4e95e49d8@nixpkgs.nixlore.dev>
In-Reply-To: <434557@nixpkgs.nixlore.dev>
References: <434557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434557/commits/2aa4e95e49d8bb7de72d65cbdc2898d4f50828c5
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libjpeg-tools/package.nix | 50 +++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/li/libjpeg-tools/package.nix

diff --git a/pkgs/by-name/li/libjpeg-tools/package.nix b/pkgs/by-name/li/libjpeg-tools/package.nix
new file mode 100644
index 000000000000..02b166817efe
--- /dev/null
+++ b/pkgs/by-name/li/libjpeg-tools/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libjpeg-tools";
+  version = "1.71";
+
+  src = fetchFromGitHub {
+    owner = "thorfdbg";
+    repo = "libjpeg";
+    rev = "25f71280913fde7400801772bbf885bb3e873242";
+    hash = "sha256-40yb9EujJp9y1PnuYLcPxK31Kj2Q4UQ5YBwXQFYXI/Y=";
+  };
+
+  outputs = [
+    "out"
+    "lib"
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    make lib
+    make final
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -m755 -D jpeg $out/bin/jpeg
+    install -m644 -D libjpeg.so $lib/lib/libjpeg
+    runHook postInstall
+  '';
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "A complete implementation of 10918-1 (JPEG) coming from jpeg.org (the ISO group) with extensions for HDR, lossless and alpha channel coding standardized as ISO/IEC 18477 (JPEG XT)";
+    homepage = "https://github.com/thorfdbg/libjpeg";
+    license = with lib.licenses; [ gpl3 ];
+    changelog = "https://github.com/thorfdbg/libjpeg/README.history";
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    platforms = lib.platforms.unix;
+    mainProgram = "jpeg";
+    # clang build fails with "ld: symbol(s) not found for architecture arm64" (on aarch64-darwin)
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
