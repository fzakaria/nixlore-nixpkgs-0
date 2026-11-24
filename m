From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multimail: init at 0.52
Date: Tue, 24 Nov 2026 07:42:16 +0000
Message-ID: <592459.patch.b15e006b9b5b@nixpkgs.nixlore.dev>
In-Reply-To: <592459@nixpkgs.nixlore.dev>
References: <592459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592459/commits/b15e006b9b5bf77eb3622d854f770488761512af
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multimail/package.nix | 54 +++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/mu/multimail/package.nix

diff --git a/pkgs/by-name/mu/multimail/package.nix b/pkgs/by-name/mu/multimail/package.nix
new file mode 100644
index 000000000000..07805422875c
--- /dev/null
+++ b/pkgs/by-name/mu/multimail/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  ncurses,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "multimail";
+  version = "0.52";
+
+  src = fetchFromGitHub {
+    owner = "wmcbrine";
+    repo = "MultiMail";
+    tag = finalAttrs.version;
+    hash = "sha256-Pi/mXGpdDaAxDNN3zBmCqO4xC91dauzdh4zw5U8+TvY=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  buildInputs = [ ncurses ];
+
+  makeFlags = [
+    "CXX=${stdenv.cc.targetPrefix}c++"
+    "LIBS=-lncurses"
+    #upstream strips the binary itself
+    "POST="
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 mm $out/bin/mm
+    install -Dm644 mm.1 $out/share/man/man1/mm.1
+    ln -s mm.1 $out/share/man/man1/mmail.1
+    runHook postInstall
+  '';
+
+  # mm has no --version flag. It prints the version on
+  # very first run.
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Offline reader for QWK, Blue Wave, etc. Multi-platform, curses-based";
+    homepage = "https://github.com/wmcbrine/MultiMail";
+    changelog = "https://github.com/wmcbrine/MultiMail/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "mm";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
