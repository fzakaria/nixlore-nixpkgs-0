From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ascii-chess: init at 1.2
Date: Thu, 08 Jan 2026 01:41:23 +0000
Message-ID: <477932.patch.cd8d2b0729b7@nixpkgs.nixlore.dev>
In-Reply-To: <477932@nixpkgs.nixlore.dev>
References: <477932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477932/commits/cd8d2b0729b724c31bdc23ca9b4e2a96f57ad680
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ascii-chess/package.nix | 59 +++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/as/ascii-chess/package.nix

diff --git a/pkgs/by-name/as/ascii-chess/package.nix b/pkgs/by-name/as/ascii-chess/package.nix
new file mode 100644
index 000000000000..8e8139b032c4
--- /dev/null
+++ b/pkgs/by-name/as/ascii-chess/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation {
+  pname = "ascii-chess";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    owner = "Parigyan";
+    repo = "ASCII-Chess";
+    rev = "f8cb9f102caa9188bbac511fe7c6df4f5759e821";
+    hash = "sha256-arP93KVmheRD3vQshgXEbRdQBgzuOz4NCoqV9+SdKTg=";
+  };
+
+  strictDeps = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    $CC $CPPFLAGS $CFLAGS -std=c99 -o ascii-chess src/chess3.c $LDFLAGS
+
+    runHook postBuild
+  '';
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  checkPhase = ''
+    runHook preCheck
+
+    printf 'QUIT\nY\n' | ./ascii-chess >/dev/null
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ascii-chess -t "$out/bin"
+    install -Dm644 README -t "$out/share/doc/ascii-chess"
+    install -Dm644 COPYING -t "$out/share/licenses/ascii-chess"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal chess game written in C";
+    homepage = "https://github.com/Parigyan/ASCII-Chess";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ Zaczero ];
+    mainProgram = "ascii-chess";
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+}
