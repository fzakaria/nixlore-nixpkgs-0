From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] znake: init at 1.18
Date: Tue, 19 May 2026 08:07:18 +0000
Message-ID: <521856.patch.8cd6c7c2a148@nixpkgs.nixlore.dev>
In-Reply-To: <521856@nixpkgs.nixlore.dev>
References: <521856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521856/commits/8cd6c7c2a148c4208405f486ca1be67a226551a8
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zn/znake/package.nix | 50 +++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/zn/znake/package.nix

diff --git a/pkgs/by-name/zn/znake/package.nix b/pkgs/by-name/zn/znake/package.nix
new file mode 100644
index 000000000000..998ad7ac67a2
--- /dev/null
+++ b/pkgs/by-name/zn/znake/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "znake";
+  version = "1.18";
+
+  src = fetchurl {
+    url = "https://downloads.sourceforge.net/project/znake-ulven/znake-${finalAttrs.version}/znake-${finalAttrs.version}.tar.gz";
+    hash = "sha256-XgFzn8R7vBwtz13169Iu3UZxGZf9XH92Cvm4Bldyr1w=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [ ncurses ];
+
+  # Fix multiple definition errors with GCC 10+
+  env.NIX_CFLAGS_COMPILE = "-fcommon";
+
+  postPatch = ''
+    substituteInPlace src/Makefile \
+      --replace-fail "CC=gcc" "CC=$CC" \
+      --replace-fail "CFLAGS=-Wall -lncurses" "CFLAGS+=-Wall -lncurses"
+
+    substituteInPlace src/main.c \
+      --replace-fail "int r;" "int r = TRUE;"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 src/znake $out/bin/znake
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Simple colorful clone of the famous game Snake";
+    homepage = "https://sourceforge.net/projects/znake-ulven/";
+    mainProgram = "znake";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
