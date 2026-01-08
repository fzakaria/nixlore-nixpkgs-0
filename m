From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anonymine: init at 0.5.5 (6b364066)
Date: Thu, 08 Jan 2026 00:57:19 +0000
Message-ID: <477918.patch.e0b5358e6287@nixpkgs.nixlore.dev>
In-Reply-To: <477918@nixpkgs.nixlore.dev>
References: <477918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477918/commits/e0b5358e628790449e3f6248fb972aad2b49858d
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anonymine/package.nix | 73 +++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/an/anonymine/package.nix

diff --git a/pkgs/by-name/an/anonymine/package.nix b/pkgs/by-name/an/anonymine/package.nix
new file mode 100644
index 000000000000..85210af49397
--- /dev/null
+++ b/pkgs/by-name/an/anonymine/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+  coreutils,
+  makeWrapper,
+  python3,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "anonymine";
+  version = "0.5.5";
+
+  src = fetchFromGitLab {
+    owner = "oskog97";
+    repo = "anonymine";
+    rev = "6b3640662eb17c9060e49a38a584271c53461b57";
+    hash = "sha256-n92lsdQ1a/DB2G/+oZVHbKNHNX35wuP1xlq9rWBPI4g=";
+  };
+
+  strictDeps = true;
+
+  postPatch = ''
+    substituteInPlace anonymine.py \
+      --replace-fail "MAKEFILE_GAME_VERSION" "${finalAttrs.version}" \
+      --replace-fail "MAKEFILE_CFGDIR" "$out/share/anonymine"
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    ./installtools/mkenginecfg hiscores.txt
+
+    install -Dm644 anonymine.py "$out/share/anonymine/anonymine.py"
+    install -Dm644 anonymine_*.py -t "$out/share/anonymine/"
+    install -Dm644 cursescfg -t "$out/share/anonymine/"
+    install -Dm644 enginecfg.built "$out/share/anonymine/enginecfg"
+
+    makeWrapper ${python3.interpreter} "$out/bin/anonymine" \
+      --add-flags "$out/share/anonymine/anonymine.py" \
+      --prefix PATH : ${lib.makeBinPath [ coreutils ]}
+
+    install -Dm644 README.md ChangeLog -t "$out/share/doc/anonymine/"
+    install -Dm644 LICENSE -t "$out/share/licenses/anonymine/"
+    cp -a doc/. "$out/share/doc/anonymine/"
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Curses mode minesweeper without guessing";
+    homepage = "https://oskog97.com/projects/anonymine/";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ Zaczero ];
+    mainProgram = "anonymine";
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
