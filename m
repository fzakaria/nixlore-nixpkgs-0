From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zombies: init at 0-unstable-2006-03-07
Date: Tue, 19 May 2026 07:00:06 +0000
Message-ID: <521835.patch.3000c743d58c@nixpkgs.nixlore.dev>
In-Reply-To: <521835@nixpkgs.nixlore.dev>
References: <521835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521835/commits/3000c743d58c11b90c16ffe2f23805d9708e8b5c
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zombies/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/zo/zombies/package.nix

diff --git a/pkgs/by-name/zo/zombies/package.nix b/pkgs/by-name/zo/zombies/package.nix
new file mode 100644
index 000000000000..1cdac1a0b86d
--- /dev/null
+++ b/pkgs/by-name/zo/zombies/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchurl,
+  stdenv,
+  clisp,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zombies";
+  version = "0-unstable-2006-03-07";
+
+  src = fetchurl {
+    url = "https://distractionandnonsense.com/zombies/zombies.lisp";
+    hash = "sha256-g2CkdGUlTYB5V3chZIhm8IwkxJkICkER6h80wcHVNmU=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 $src $out/share/zombies/zombies.lisp
+
+    makeWrapper ${clisp}/bin/clisp $out/bin/zombies \
+      --add-flags "$out/share/zombies/zombies.lisp"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Minimalist Common Lisp Zombies rougelike";
+    homepage = "https://distractionandnonsense.com/zombies/";
+    mainProgram = "zombies";
+    #The game is released under joke Zombie Public License (ZPL).
+    #This means you can use the code for anything you like.
+    license = lib.licenses.free;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
