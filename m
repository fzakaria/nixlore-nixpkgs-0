From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] levin: init at 0.0.3
Date: Sat, 28 Mar 2026 04:42:03 +0000
Message-ID: <504286.patch.d6b5082092d2@nixpkgs.nixlore.dev>
In-Reply-To: <504286@nixpkgs.nixlore.dev>
References: <504286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504286/commits/d6b5082092d24274d95efd6e09e541697a33be12
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/levin/package.nix | 58 +++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/le/levin/package.nix

diff --git a/pkgs/by-name/le/levin/package.nix b/pkgs/by-name/le/levin/package.nix
new file mode 100644
index 000000000000..f9beb3dace20
--- /dev/null
+++ b/pkgs/by-name/le/levin/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  openssl,
+  boost,
+  curl,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "levin";
+  version = "0.0.3";
+
+  src = fetchFromGitHub {
+    owner = "bjesus";
+    repo = "levin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Nzob0xD/02gFmfm86BW9joCWIl+DO3PtP4Ok/GIRm9M=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    boost
+    curl
+  ];
+
+  # require network access
+  cmakeFlags = [ "-DLEVIN_BUILD_TESTS=off" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp platforms/linux/levin $out/bin/levin
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Levin is the easiest way to support Anna's Archive and spread human knowledge";
+    homepage = "https://github.com/bjesus/levin";
+    changelog = "https://github.com/bjesus/levin/releases/tag/${finalAttrs.src.tag}";
+    maintainers = with lib.maintainers; [ chillcicada ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    mainProgram = "levin";
+  };
+})
