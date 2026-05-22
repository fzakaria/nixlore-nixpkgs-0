From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinpog: init at 1.0
Date: Fri, 22 May 2026 11:48:57 +0000
Message-ID: <522991.patch.c41c0e5ab339@nixpkgs.nixlore.dev>
In-Reply-To: <522991@nixpkgs.nixlore.dev>
References: <522991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522991/commits/c41c0e5ab339738a5049e7428d70acb0cfbc839a
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinpog/package.nix | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/pi/pinpog/package.nix

diff --git a/pkgs/by-name/pi/pinpog/package.nix b/pkgs/by-name/pi/pinpog/package.nix
new file mode 100644
index 000000000000..053c1947e41b
--- /dev/null
+++ b/pkgs/by-name/pi/pinpog/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nasm,
+  qemu,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pinpog";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "tsoding";
+    repo = "pinpog";
+    tag = finalAttrs.version;
+    hash = "sha256-9zhnSCHlzIYQYxl3MgGvrJBCfWfYLxVwLKjdXzrifRc=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  makeFlags = [ "pinpog" ];
+
+  nativeBuildInputs = [
+    nasm
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 pinpog \
+      $out/share/pinpog/pinpog.img
+
+    makeWrapper ${qemu}/bin/qemu-system-i386 \
+      $out/bin/pinpog \
+      --add-flags "-drive format=raw,file=$out/share/pinpog/pinpog.img,if=floppy,readonly=on"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "512-byte boot sector Pong like game";
+    homepage = "https://github.com/tsoding/pinpog";
+    changelog = "https://github.com/tsoding/pinpog/releases/tag/${finalAttrs.version}";
+    mainProgram = "pinpog";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
