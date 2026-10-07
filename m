From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] memprocfs: init at v5.19
Date: Wed, 07 Oct 2026 16:42:48 +0000
Message-ID: <571412.patch.964778a2683d@nixpkgs.nixlore.dev>
In-Reply-To: <571412@nixpkgs.nixlore.dev>
References: <571412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571412/commits/964778a2683d6686295d6168024bee6431c5c662
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memprocfs/package.nix | 80 +++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/me/memprocfs/package.nix

diff --git a/pkgs/by-name/me/memprocfs/package.nix b/pkgs/by-name/me/memprocfs/package.nix
new file mode 100644
index 000000000000..85da53545c0e
--- /dev/null
+++ b/pkgs/by-name/me/memprocfs/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libusb1,
+  fuse2,
+  lz4,
+  leechcore,
+  openssl,
+  python3,
+  versionCheckHook,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "memprocfs";
+  version = "5.19";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ufrisk";
+    repo = "MemProcFS";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xWsG01fYu/2hbNwW8dZ3+KIVGTmEF2xmQRRqZjJzs8c=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    libusb1
+    fuse2
+    lz4
+    leechcore
+    openssl
+    python3
+  ];
+
+  postPatch = ''
+    substituteInPlace vmm/Makefile \
+      --replace-fail "../files/leechcore.so" "${leechcore}/lib/leechcore.so"
+    substituteInPlace memprocfs/Makefile \
+      --replace-fail "../files/leechcore.so" "${leechcore}/lib/leechcore.so"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    make -C vmm
+    make -C memprocfs
+    make -C m_vmemd
+    make -C vmmpyc
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 files/leechcore.so -t "$out/lib"
+
+    install -Dm755 files/vmm.so -t "$out/lib"
+    install -Dm644 vmm/vmm.h -t "$out/include"
+    install -Dm755 files/memprocfs -t "$out/bin"
+
+    install -Dm755 files/plugins/m_vmemd.so -t "$out/lib/plugins"
+
+    install -Dm755 files/vmmpyc.so -t "$out/lib"
+    install -Dm644 vmmpyc/vmmpyc.h -t "$out/include"
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Browse and analyze physical memory through a virtual file system";
+    homepage = "https://github.com/ufrisk/MemProcFS/";
+    changelog = "https://github.com/ufrisk/MemProcFS/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.linux;
+    mainProgram = "memprocfs";
+  };
+})
