From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bootle: init at 0-unstable-2022-02-28
Date: Sat, 23 May 2026 11:35:48 +0000
Message-ID: <523322.patch.ac8025f09b74@nixpkgs.nixlore.dev>
In-Reply-To: <523322@nixpkgs.nixlore.dev>
References: <523322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523322/commits/ac8025f09b74e9d0a360f9e9f484f2c3176d9cb8
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootle/package.nix | 71 ++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/bo/bootle/package.nix

diff --git a/pkgs/by-name/bo/bootle/package.nix b/pkgs/by-name/bo/bootle/package.nix
new file mode 100644
index 000000000000..d9842f8fce72
--- /dev/null
+++ b/pkgs/by-name/bo/bootle/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  nasm,
+  fetchFromGitHub,
+  makeWrapper,
+  qemu,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bootle";
+  version = "0-unstable-2022-02-28";
+
+  src = fetchFromGitHub {
+    owner = "nanochess";
+    repo = "bootle";
+    rev = "6ea8d9aaf7d4ad9302dcfabc452a595bfe19fddc";
+    hash = "sha256-bGEPViBEUFr41MY3DGlJmbOqeFlSHQd1R+CMl7Dp4A0=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    nasm
+  ];
+
+  buildInputs = [ qemu ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    make
+
+    nasm -f bin \
+      -o bootle2.img \
+      bootle2.asm
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 bootle.img \
+      $out/share/bootle/bootle.img
+
+    install -Dm644 bootle2.img \
+      $out/share/bootle/bootle2.img
+
+    makeWrapper ${qemu}/bin/qemu-system-i386 \
+      $out/bin/bootle \
+      --add-flags "-drive format=raw,file=$out/share/bootle/bootle.img,if=floppy,readonly=on"
+
+
+
+    makeWrapper ${qemu}/bin/qemu-system-i386 \
+      $out/bin/bootle2 \
+      --add-flags "-drive format=raw,file=$out/share/bootle/bootle2.img,if=floppy,readonly=on"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A Wordle clone in a x86 assembly";
+    homepage = "https://github.com/nanochess/bootle";
+    mainProgram = "bootle";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
