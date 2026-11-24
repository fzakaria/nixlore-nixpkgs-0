From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] _0wm-opmode: init at 0-unstable-2026-10-06
Date: Tue, 24 Nov 2026 11:32:29 +0000
Message-ID: <592528.patch.4a75a7a7361c@nixpkgs.nixlore.dev>
In-Reply-To: <592528@nixpkgs.nixlore.dev>
References: <592528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592528/commits/4a75a7a7361c36bc21f8dbaa6b08f92a3883d181
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated and adapted from:
https://github.com/ngi-nix/ngipkgs/blob/e743e792ea/pkgs/by-name/_0wm-opmode/package.nix
---
 pkgs/by-name/_0/_0wm-opmode/package.nix | 68 +++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/_0/_0wm-opmode/package.nix

diff --git a/pkgs/by-name/_0/_0wm-opmode/package.nix b/pkgs/by-name/_0/_0wm-opmode/package.nix
new file mode 100644
index 000000000000..fea0f5acc924
--- /dev/null
+++ b/pkgs/by-name/_0/_0wm-opmode/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  serve,
+  xsel,
+  nix-update-script,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "0wm-opmode";
+  version = "0-unstable-2026-10-06";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lab0-cc";
+    repo = "0WM-OpMode";
+    rev = "7616d9c00138aa6c45dfa5c474015ace516f94d2";
+    hash = "sha256-dpsUZT8SpOAWupnYBE4jTLIJnpRV17r6R2j52hTGcuM=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -r * $out
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper ${lib.getExe serve} $out/bin/0wm-opmode \
+      --prefix PATH : ${lib.makeBinPath [ xsel ]} \
+      --add-flags "--symlinks" \
+      --set-default "OP_MODE_ADDRESS" "127.0.0.1" \
+      --set-default "OP_MODE_PORT" "8001" \
+      --add-flags '-l "tcp://$OP_MODE_ADDRESS:$OP_MODE_PORT"' \
+      --chdir $out
+  '';
+
+  passthru = {
+    tests = nixosTests._0wm;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version=branch"
+        "--version-regex=(0-unstable-.*)"
+      ];
+    };
+  };
+
+  meta = {
+    description = "0WM operator frontend";
+    homepage = "https://github.com/lab0-cc/0WM-OpMode";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "0wm-opmode";
+  };
+})
