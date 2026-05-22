From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bricks: init at 0-unstable-2020-03-10
Date: Fri, 22 May 2026 12:26:26 +0000
Message-ID: <522999.patch.1e9dfa544985@nixpkgs.nixlore.dev>
In-Reply-To: <522999@nixpkgs.nixlore.dev>
References: <522999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522999/commits/1e9dfa5449856901a46f64438551f251e0b132b5
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bricks/package.nix | 51 ++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/br/bricks/package.nix

diff --git a/pkgs/by-name/br/bricks/package.nix b/pkgs/by-name/br/bricks/package.nix
new file mode 100644
index 000000000000..0836cc4e01ec
--- /dev/null
+++ b/pkgs/by-name/br/bricks/package.nix
@@ -0,0 +1,51 @@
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
+  pname = "bricks";
+  version = "0-unstable-2020-03-10";
+
+  src = fetchFromGitHub {
+    owner = "nanochess";
+    repo = "bricks";
+    rev = "8fb4d78f50e43c19a9ba35d68692cb2abe04e1df";
+    hash = "sha256-f7X4G1hNdaeBSDnIusLSAE+VoqVlLFq0ebi8Y5STtFo=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    nasm
+    makeWrapper
+  ];
+
+  buildInputs = [ qemu ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 bricks.img \
+      $out/share/bricks/bricks.img
+
+    makeWrapper ${qemu}/bin/qemu-system-i386 \
+      $out/bin/bricks \
+      --add-flags "-drive format=raw,file=$out/share/bricks/bricks.img,if=floppy,readonly=on"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "510-byte boot sector brick breaker game";
+    homepage = "https://github.com/nanochess/bricks";
+    mainProgram = "bricks";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
