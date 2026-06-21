From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] battleships: init at 2.15
Date: Sun, 21 Jun 2026 08:19:49 +0000
Message-ID: <533855.patch.c7e7d44f5557@nixpkgs.nixlore.dev>
In-Reply-To: <533855@nixpkgs.nixlore.dev>
References: <533855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533855/commits/c7e7d44f555793bc8d169a0c060ebccf64b7581b
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/battleships/package.nix | 77 +++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/ba/battleships/package.nix

diff --git a/pkgs/by-name/ba/battleships/package.nix b/pkgs/by-name/ba/battleships/package.nix
new file mode 100644
index 000000000000..ae2fe61d8fe7
--- /dev/null
+++ b/pkgs/by-name/ba/battleships/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  ncurses,
+  asciidoctor,
+  installShellFiles,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "battleships";
+  version = "2.15";
+
+  src = fetchFromGitLab {
+    owner = "esr";
+    repo = "bs";
+    tag = finalAttrs.version;
+    hash = "sha256-7HOqgiZ/KeY+ZKZVaM6Dl52S32NiVvWwwxByVQcJ49g=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    asciidoctor
+    installShellFiles
+  ];
+
+  buildInputs = [
+    ncurses
+  ];
+
+  buildFlags = [
+    "bs"
+    "bs.6"
+  ];
+
+  # Upstream bs.c has two declaration mismatches that newer GCC treats
+  # as errors
+  postPatch = ''
+    substituteInPlace bs.c  \
+      --replace-fail "static bool checkplace(int b, ship_t *ss, int vis);"  \
+                     "static bool checkplace(int b, const ship_t *ss, int vis);"  \
+      --replace-fail "static void do_options(int c, const char *op[]) {"  \
+                     "static void do_options(int c, char *op[]) {"
+
+    substituteInPlace bs.desktop  \
+      --replace-fail "Exec=bs" "Exec=battleships"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 bs $out/bin/battleships
+    cp bs.6 battleships.6
+    installManPage battleships.6
+    install -Dm644 bs.desktop $out/share/applications/battleships.desktop
+    install -Dm644 battleship.png  \
+      $out/share/icons/hicolor/32x32/apps/battleship.png
+    install -Dm644 bs.adoc $out/share/appdata/battleships.adoc
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "The classic game of Battleships against the computer";
+    homepage = "https://gitlab.com/esr/bs";
+    changelog = "https://gitlab.com/esr/bs/-/tags/${finalAttrs.version}";
+    mainProgram = "battleships";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
