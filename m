From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arkurses: init at 0-unstable-2013-10-28
Date: Thu, 08 Jan 2026 01:36:26 +0000
Message-ID: <477930.patch.d5be87bf41a3@nixpkgs.nixlore.dev>
In-Reply-To: <477930@nixpkgs.nixlore.dev>
References: <477930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477930/commits/d5be87bf41a33296a75c601f75f58876d2f98cdb
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arkurses/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ar/arkurses/package.nix

diff --git a/pkgs/by-name/ar/arkurses/package.nix b/pkgs/by-name/ar/arkurses/package.nix
new file mode 100644
index 000000000000..3dae0eb44d39
--- /dev/null
+++ b/pkgs/by-name/ar/arkurses/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  ncurses,
+}:
+
+stdenv.mkDerivation {
+  pname = "arkurses";
+  version = "0-unstable-2013-10-28";
+
+  src = fetchFromGitHub {
+    owner = "gilzoide";
+    repo = "Arkurses";
+    rev = "0661ced1b64d006b0663e4df677c9d7166befd16";
+    hash = "sha256-dnIn9o0oA0rRBKo+nZZLdPAyOfF4Wo/Ak7C3J7EnGOA=";
+  };
+
+  strictDeps = true;
+
+  buildInputs = [ ncurses ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    $CC $CPPFLAGS $CFLAGS arkurses.c -o arkurses \
+      $LDFLAGS -lpanel -lncurses
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 arkurses -t "$out/bin"
+    install -Dm644 README.md -t "$out/share/doc/arkurses"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Arkanoid clone in a terminal, using ncurses";
+    homepage = "https://github.com/gilzoide/Arkurses";
+    license = lib.licenses.unfree;
+    mainProgram = "arkurses";
+    maintainers = with lib.maintainers; [ Zaczero ];
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+}
