From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chocolatey: init at 2.7.2
Date: Thu, 21 May 2026 19:39:00 +0000
Message-ID: <522770.patch.5c048dcd2f5a@nixpkgs.nixlore.dev>
In-Reply-To: <522770@nixpkgs.nixlore.dev>
References: <522770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522770/commits/5c048dcd2f5a2637d120bb929a6ffa5b87f651f6
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chocolatey/package.nix | 62 ++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ch/chocolatey/package.nix

diff --git a/pkgs/by-name/ch/chocolatey/package.nix b/pkgs/by-name/ch/chocolatey/package.nix
new file mode 100644
index 000000000000..2ed71059a89c
--- /dev/null
+++ b/pkgs/by-name/ch/chocolatey/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  coreutils,
+  fetchurl,
+  makeWrapper,
+  mono,
+  testers,
+  chocolatey,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "chocolatey";
+  version = "2.7.2";
+
+  src = fetchurl {
+    url = "https://github.com/chocolatey/choco/releases/download/${finalAttrs.version}/chocolatey.v${finalAttrs.version}.tar.gz";
+    hash = "sha256-x29mz/qyQqWb3PaciOBb9MjWQw9OX5yfXEXZdz/1v3s=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/chocolatey
+    cp -r . $out/share/chocolatey
+    makeWrapper ${lib.getExe mono} $out/bin/choco \
+      --prefix PATH : ${lib.makeBinPath [ coreutils ]} \
+      --run 'runtimeDir="''${CHOCOLATEY_NIX_STATE:-''${XDG_CACHE_HOME:-$HOME/.cache}/chocolatey-nix/${finalAttrs.version}}"' \
+      --run 'if [ ! -e "$runtimeDir/choco.exe" ]; then rm -rf "$runtimeDir"; mkdir -p "$runtimeDir"; cp -R '"$out"'/share/chocolatey/. "$runtimeDir/"; chmod -R u+w "$runtimeDir"; fi' \
+      --run 'cd "$runtimeDir"' \
+      --add-flags "choco.exe"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = chocolatey;
+      command = "HOME=$(mktemp -d) choco --version";
+      version = finalAttrs.version;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Package manager for Windows";
+    homepage = "https://chocolatey.org/";
+    changelog = "https://github.com/chocolatey/choco/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ caniko ];
+    mainProgram = "choco";
+    inherit (mono.meta) platforms;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+  };
+})
