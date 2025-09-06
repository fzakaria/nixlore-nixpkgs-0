From: "Alexander Johansen" <alex@alejoh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ntrviewer-hr: init at 0.3.5.6
Date: Sat, 06 Sep 2025 23:57:00 +0000
Message-ID: <440787.patch.3eb2a83cb5c6@nixpkgs.nixlore.dev>
In-Reply-To: <440787@nixpkgs.nixlore.dev>
References: <440787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440787/commits/3eb2a83cb5c63c9a9422228612d3c8911888cda1
X-GitHub-Login: alejoheu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntrviewer-hr/package.nix | 66 ++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/nt/ntrviewer-hr/package.nix

diff --git a/pkgs/by-name/nt/ntrviewer-hr/package.nix b/pkgs/by-name/nt/ntrviewer-hr/package.nix
new file mode 100644
index 000000000000..da9b0378fb43
--- /dev/null
+++ b/pkgs/by-name/nt/ntrviewer-hr/package.nix
@@ -0,0 +1,66 @@
+{ callPackage,
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nixos,
+  testers,
+  versionCheckHook,
+  sdl3,
+  pkg-config,
+  vulkan-headers,
+  libplacebo,
+  librashader,
+  lcms,
+  libunwind,
+  shaderc,
+  nasm
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ntrviewer-hr";
+  version = "0.3.5.6";
+
+  src = fetchFromGitHub {
+    owner = "xzn";
+    repo = "ntrviewer-hr";
+    tag = "v${finalAttrs.version}";
+    sha256 = "0ir9q3j84gnbn7fiwmx9mrnhpl82gxplhqni2q7cf6y9i1mqm1wb";
+  };
+
+  buildInputs = [
+    sdl3
+    libplacebo
+    vulkan-headers
+  ];
+
+  nativeBuildInputs = [
+    librashader
+    pkg-config
+    lcms
+    libunwind
+    shaderc
+    nasm
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-I${librashader}/include/librashader"; # necessary because the librashader package works differently from the other build packages
+
+  doCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+    ls -la
+    mkdir -p $out/bin
+    install -m755 ntrviewer $out/bin/ntrviewer
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Viewer for wireless screen casting from New 3DS/New 2DS to PC (Windows/Linux/macOS)";
+    homepage = "https://github.com/xzn/ntrviewer-hr";
+    changelog = "https://github.com/xzn/ntrviewer-hr/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ alejoheu ];
+    mainProgram = "ntrviewer";
+    platforms = lib.platforms.all;
+  };
+})
