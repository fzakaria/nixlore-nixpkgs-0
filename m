From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scoop-installer: init at 0.5.3
Date: Fri, 22 May 2026 07:12:55 +0000
Message-ID: <522935.patch.6dd5e99a2627@nixpkgs.nixlore.dev>
In-Reply-To: <522935@nixpkgs.nixlore.dev>
References: <522935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522935/commits/6dd5e99a2627eb4ba5203f7295e568f51ac0af5f
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scoop-installer/package.nix | 67 +++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/sc/scoop-installer/package.nix

diff --git a/pkgs/by-name/sc/scoop-installer/package.nix b/pkgs/by-name/sc/scoop-installer/package.nix
new file mode 100644
index 000000000000..232289e40d1f
--- /dev/null
+++ b/pkgs/by-name/sc/scoop-installer/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  runCommand,
+  powershell,
+  scoop-installer,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "scoop-installer";
+  version = "0.5.3";
+
+  src = fetchFromGitHub {
+    owner = "ScoopInstaller";
+    repo = "Scoop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3/fU4UGou2n4wBhj9gqRDrmdbzMd9pWuNn2gZbeCF/0=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/scoop
+    cp -r . $out/share/scoop
+
+    makeWrapper ${lib.getExe powershell} $out/bin/scoop \
+      --run 'export SCOOP="''${SCOOP:-$HOME/scoop}"' \
+      --run 'mkdir -p "$SCOOP/shims" "$SCOOP/buckets"' \
+      --add-flags "-NoLogo -NoProfile -ExecutionPolicy Bypass -File $out/share/scoop/bin/scoop.ps1"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests.help =
+      runCommand "scoop-help-test"
+        {
+          name = "scoop-help-test";
+          nativeBuildInputs = [ scoop-installer ];
+        }
+        ''
+          export HOME="$PWD/home"
+          scoop help > output
+          grep -F "Usage: scoop <command> [<args>]" output
+          touch $out
+        '';
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Command-line installer for Windows";
+    homepage = "https://scoop.sh/";
+    changelog = "https://github.com/ScoopInstaller/Scoop/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      unlicense
+    ];
+    maintainers = with lib.maintainers; [ caniko ];
+    mainProgram = "scoop";
+    inherit (powershell.meta) platforms;
+  };
+})
