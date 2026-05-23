From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] asmsnake: init at 0-unstable-2017-02-03
Date: Sat, 23 May 2026 11:57:31 +0000
Message-ID: <523330.patch.6f8d85ca4df2@nixpkgs.nixlore.dev>
In-Reply-To: <523330@nixpkgs.nixlore.dev>
References: <523330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523330/commits/6f8d85ca4df2593211a974af69c5669446334bed
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asmsnake/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/as/asmsnake/package.nix

diff --git a/pkgs/by-name/as/asmsnake/package.nix b/pkgs/by-name/as/asmsnake/package.nix
new file mode 100644
index 000000000000..0bf0e4a1e408
--- /dev/null
+++ b/pkgs/by-name/as/asmsnake/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  nasm,
+  fetchFromGitLab,
+  makeWrapper,
+  qemu,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "asmsnake";
+  version = "0-unstable-2017-02-03";
+
+  src = fetchFromGitLab {
+    owner = "pmikkelsen";
+    repo = "asm_snake";
+    rev = "981e91a050e253e55770c8534f7f0a657941ca89";
+    hash = "sha256-ScaYeog6mm6tRWOZCN0A3/DYlB5lhYLwmJx0mWxT5uo=";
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
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 snake.bin \
+      $out/share/asmsnake/snake.img
+
+    makeWrapper ${qemu}/bin/qemu-system-i386 \
+      $out/bin/asmsnake \
+      --add-flags "-drive format=raw,file=$out/share/asmsnake/snake.img,if=floppy,readonly=on"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Snake game in x86 assembly";
+    homepage = "https://gitlab.com/pmikkelsen/asm_snake";
+    mainProgram = "asmsnake";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
