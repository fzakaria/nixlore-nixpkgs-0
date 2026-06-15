From: "Pascal0577" <181921662+Pascal0577@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vramfs: init at unstable-2025-11-02
Date: Mon, 15 Jun 2026 00:19:07 +0000
Message-ID: <531823.patch.5ccf757d418f@nixpkgs.nixlore.dev>
In-Reply-To: <531823@nixpkgs.nixlore.dev>
References: <531823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531823/commits/5ccf757d418fb5a56218e365d5d7c03b5f576be9
X-GitHub-Login: Pascal0577
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vramfs/package.nix | 48 ++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/vr/vramfs/package.nix

diff --git a/pkgs/by-name/vr/vramfs/package.nix b/pkgs/by-name/vr/vramfs/package.nix
new file mode 100644
index 000000000000..a3af7fdd4959
--- /dev/null
+++ b/pkgs/by-name/vr/vramfs/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  fuse3,
+  opencl-clhpp,
+  ocl-icd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vramfs";
+  version = "unstable-2025-11-02";
+
+  src = fetchFromGitHub {
+    owner = "Overv";
+    repo = "vramfs";
+    rev = "cc2605e11a08ccd5651a816d28ec4d11f18836c9";
+    hash = "sha256-BllW4kP4hYtqhhcdjz/WzunyvmaLuSFl1ia2Zad4NUM=";
+  };
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    fuse3
+    opencl-clhpp
+    ocl-icd
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin/vramfs $out/bin/vramfs
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "VRAM based file system for Linux";
+    homepage = "https://github.com/Overv/vramfs";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "vramfs";
+    maintainers = with lib.maintainers; [ pascal ];
+  };
+})
