From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pcileech: init at v4.20
Date: Wed, 07 Oct 2026 16:42:49 +0000
Message-ID: <571412.patch.73342294597b@nixpkgs.nixlore.dev>
In-Reply-To: <571412@nixpkgs.nixlore.dev>
References: <571412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571412/commits/73342294597b21af7ff598098af11412b3780187
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcileech/package.nix | 72 ++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/pc/pcileech/package.nix

diff --git a/pkgs/by-name/pc/pcileech/package.nix b/pkgs/by-name/pc/pcileech/package.nix
new file mode 100644
index 000000000000..3be341f67b5d
--- /dev/null
+++ b/pkgs/by-name/pc/pcileech/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libusb1,
+  fuse2,
+  openssl,
+  lz4,
+  leechcore,
+  memprocfs,
+  versionCheckHook,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pcileech";
+  version = "4.20";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ufrisk";
+    repo = "pcileech";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2F/Qoh5BU9obosM6VOKnkRJwktMGDaP8N87FI2OvZ8s=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    libusb1
+    fuse2
+    openssl
+    lz4
+    leechcore
+    memprocfs
+  ];
+
+  postPatch = ''
+    substituteInPlace pcileech/Makefile \
+      --replace-fail "../files/vmm.so" "${memprocfs}/lib/vmm.so" \
+      --replace-fail "../files/leechcore.so" "${leechcore}/lib/leechcore.so"
+  '';
+
+  makeFlags = [
+    "-C"
+    "pcileech"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 files/pcileech -t "$out/bin"
+    install -Dm755 files/vmm.so -t "$out/lib"
+    install -Dm755 files/leechcore.so -t "$out/lib"
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = [
+    "info"
+    "-help"
+  ];
+
+  meta = {
+    description = "Direct Memory Access (DMA) Attack Software";
+    homepage = "https://github.com/ufrisk/pcileech/";
+    changelog = "https://github.com/ufrisk/pcileech/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.linux;
+    mainProgram = "pcileech";
+  };
+})
