From: "jpotier" <jpo.contributes.to.nixos@marvid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soundthread: init at 0.4.0-beta
Date: Sun, 11 Jan 2026 17:43:21 +0000
Message-ID: <479100.patch.5f9ff75bafab@nixpkgs.nixlore.dev>
In-Reply-To: <479100@nixpkgs.nixlore.dev>
References: <479100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479100/commits/5f9ff75bafab6adfef3dcf68a2061eb671f5f3a4
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SoundThread is a GODOT Node based GUI for The Composers Desktop Project.
---
 pkgs/by-name/so/soundthread/package.nix | 60 +++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/so/soundthread/package.nix

diff --git a/pkgs/by-name/so/soundthread/package.nix b/pkgs/by-name/so/soundthread/package.nix
new file mode 100644
index 000000000000..c90f759f8975
--- /dev/null
+++ b/pkgs/by-name/so/soundthread/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  godot,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "soundthread";
+  version = "0.4.0-beta";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "j-p-higgins";
+    repo = "SoundThread";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-JOmi+qJpoE+lZFlaedvQFHaMvlbSQWRQAVFQO/Bi+Ys=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    godot
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    export HOME=$(mktemp -d)
+    mkdir -p $HOME/.local/share/godot/
+    ln -s "${godot.export-template}"/share/godot/export_templates "$HOME"/.local/share/godot/
+    mkdir -p build
+    godot4 --headless --export-release "Linux" ./build/soundthread
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m 755 -t $out/libexec ./build/soundthread
+    install -D -m 644 -T ./theme/images/icon.png $out/share/icons/hicolor/256x256/apps/soundthread.png
+    install -d -m 755 $out/bin
+    ln -s $out/libexec/soundthread $out/bin/soundthread
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/j-p-higgins/SoundThread";
+    description = "Node based GUI for The Composers Desktop Project";
+    license = lib.licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ jpotier ];
+    mainProgram = "soundthread";
+  };
+})
