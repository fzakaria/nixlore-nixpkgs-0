From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awkaster: init at 0-unstable-2023-01-20
Date: Thu, 08 Jan 2026 02:14:19 +0000
Message-ID: <477941.patch.6267998c0e6c@nixpkgs.nixlore.dev>
In-Reply-To: <477941@nixpkgs.nixlore.dev>
References: <477941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477941/commits/6267998c0e6c0256c6a50a0560ee71dfdf6dbedd
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awkaster/package.nix | 58 ++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/aw/awkaster/package.nix

diff --git a/pkgs/by-name/aw/awkaster/package.nix b/pkgs/by-name/aw/awkaster/package.nix
new file mode 100644
index 000000000000..e78a81a85d93
--- /dev/null
+++ b/pkgs/by-name/aw/awkaster/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gawk,
+  makeWrapper,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "awkaster";
+  version = "0-unstable-2023-01-20";
+
+  src = fetchFromGitHub {
+    owner = "TheMozg";
+    repo = "awk-raycaster";
+    rev = "ac7f1b03554ca1c662ea2951cdd9f0b586075890";
+    hash = "sha256-g8jrVCQsdEASzE0HUpACQIhMslXbBpMH9Z7+rYVwEqg=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 awkaster.awk "$out/share/awkaster/awkaster.awk"
+    install -Dm644 README.md -t "$out/share/doc/awkaster"
+    install -Dm644 LICENSE -t "$out/share/licenses/awkaster"
+
+    makeWrapper ${gawk}/bin/gawk "$out/bin/awkaster" \
+      --add-flags "-f $out/share/awkaster/awkaster.awk"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    printf "q" | "$out/bin/awkaster" | grep -Fq "You quit."
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Awk-based pseudo-3D dungeon game inspired by Wolfenstein 3D";
+    homepage = "https://github.com/TheMozg/awk-raycaster";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Zaczero ];
+    mainProgram = "awkaster";
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+}
