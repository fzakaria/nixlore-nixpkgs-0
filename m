From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arkanoid-bash: init at 0-unstable-2025-02-10
Date: Thu, 08 Jan 2026 01:16:08 +0000
Message-ID: <477923.patch.600b585d99f9@nixpkgs.nixlore.dev>
In-Reply-To: <477923@nixpkgs.nixlore.dev>
References: <477923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477923/commits/600b585d99f9ca04a54fe221dfdb3befc8c13a57
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arkanoid-bash/package.nix | 74 +++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/ar/arkanoid-bash/package.nix

diff --git a/pkgs/by-name/ar/arkanoid-bash/package.nix b/pkgs/by-name/ar/arkanoid-bash/package.nix
new file mode 100644
index 000000000000..463c573eb6f6
--- /dev/null
+++ b/pkgs/by-name/ar/arkanoid-bash/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  bash,
+  coreutils,
+  gawk,
+  gnused,
+  makeWrapper,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "arkanoid-bash";
+  version = "0-unstable-2025-02-10";
+
+  src = fetchFromGitHub {
+    owner = "bolknote";
+    repo = "shellgames";
+    rev = "3e43ec2329ac4dec5f5150832929371759aba9fd";
+    hash = "sha256-0pRe+3JM1xTFcX/sWW2BQFlEJcMcv/94RWkRqs5inV0=";
+  };
+
+  strictDeps = true;
+
+  postPatch = ''
+    substituteInPlace arcanoid.sh \
+      --replace-fail \
+        'pkill -F <(printf "%d" $CHILD) bash' \
+        'kill "$CHILD"'
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  doCheck = stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform;
+  checkPhase = ''
+    runHook preCheck
+
+    ${stdenvNoCC.shellDryRun} arcanoid.sh
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 arcanoid.sh -t "$out/share/arkanoid-bash"
+    install -Dm644 README -t "$out/share/doc/arkanoid-bash"
+
+    makeWrapper ${bash}/bin/bash "$out/bin/arkanoid-bash" \
+      --add-flags "$out/share/arkanoid-bash/arcanoid.sh" \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          coreutils
+          gawk
+          gnused
+        ]
+      }"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Arkanoid-style terminal game written in Bash";
+    homepage = "https://github.com/bolknote/shellgames";
+    license = lib.licenses.unfree;
+    mainProgram = "arkanoid-bash";
+    maintainers = with lib.maintainers; [ Zaczero ];
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
