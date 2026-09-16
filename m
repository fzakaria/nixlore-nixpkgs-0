From: "FraioVeio" <fraiomobile@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mimir-sleep: init at 2.0.0
Date: Wed, 16 Sep 2026 12:51:26 +0000
Message-ID: <563885.patch.781482e979b7@nixpkgs.nixlore.dev>
In-Reply-To: <563885@nixpkgs.nixlore.dev>
References: <563885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563885/commits/781482e979b7b28eb2386832b95883590891eada
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5)
(cherry picked from commit d345e34a456d466156e0011b6c1fb00f5d068f13)
---
 pkgs/by-name/mi/mimir-sleep/package.nix | 60 +++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/mi/mimir-sleep/package.nix

diff --git a/pkgs/by-name/mi/mimir-sleep/package.nix b/pkgs/by-name/mi/mimir-sleep/package.nix
new file mode 100644
index 000000000000..2dc556daa1c2
--- /dev/null
+++ b/pkgs/by-name/mi/mimir-sleep/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+  bashNonInteractive,
+  gawk,
+  sox,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mimir-sleep";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "FraioVeio";
+    repo = "mimir";
+    tag = finalAttrs.version;
+    hash = "sha256-TahlhXE5BWGGL2AKmgiAdruUkNgQSId/QwoJEfplHCc=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ bashNonInteractive ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 mimir.sh "$out/bin/mimir"
+    install -Dm444 -t "$out/share/mimir" mimir/esleep1.wav mimir/esleep2.wav
+
+    patchShebangs "$out/bin/mimir"
+    wrapProgram "$out/bin/mimir" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          gawk
+          sox
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Drop-in `sleep` replacement that plays soothing sound effects while your computer is asleep";
+    homepage = "https://github.com/FraioVeio/mimir";
+    changelog = "https://github.com/FraioVeio/mimir/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fraioveio ];
+    platforms = lib.platforms.unix;
+    mainProgram = "mimir";
+  };
+})
