From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] _0wm-client: init at 0-unstable-2026-10-09
Date: Tue, 24 Nov 2026 11:32:27 +0000
Message-ID: <592528.patch.99c3271d15fb@nixpkgs.nixlore.dev>
In-Reply-To: <592528@nixpkgs.nixlore.dev>
References: <592528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592528/commits/99c3271d15fb2c130106b78f8a3cb18ad15e6d06
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated and adapted from:
https://github.com/ngi-nix/ngipkgs/blob/e743e792ea/pkgs/by-name/_0wm-client/package.nix
---
 pkgs/by-name/_0/_0wm-client/package.nix | 82 +++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/_0/_0wm-client/package.nix

diff --git a/pkgs/by-name/_0/_0wm-client/package.nix b/pkgs/by-name/_0/_0wm-client/package.nix
new file mode 100644
index 000000000000..71c3edb0689d
--- /dev/null
+++ b/pkgs/by-name/_0/_0wm-client/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  serve,
+  xsel,
+  nix-update-script,
+  nixosTests,
+
+  configFile ? null,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "0wm-client";
+  version = "0-unstable-2026-10-09";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lab0-cc";
+    repo = "0WM-Client";
+    rev = "31228b74018542d0de70a47f1cc07f2d0dd91c8c";
+    hash = "sha256-YxfcXp6KHmiL+kemdCBRY9LfRm9vrniIB/HtlojscHU=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  postConfigure = ''
+    substituteInPlace js/app.mjs \
+      --replace-fail \
+        'http://ap.local' \
+        'http://127.0.0.1:8003'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -r * $out
+
+    ${lib.optionalString (configFile != null) ''
+      # no other easy way to specify the config file but to replace it
+      install -m 600 ${configFile} $out/config.json
+    ''}
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper ${lib.getExe serve} $out/bin/0wm-client \
+      --prefix PATH : ${lib.makeBinPath [ xsel ]} \
+      --add-flags "--symlinks" \
+      --set-default "CLIENT_ADDRESS" "127.0.0.1" \
+      --set-default "CLIENT_PORT" "8002" \
+      --add-flags '-l "tcp://$CLIENT_ADDRESS:$CLIENT_PORT"' \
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
+    description = "0WM mobile client frontend";
+    homepage = "https://github.com/lab0-cc/0WM-Client";
+    mainProgram = "0wm-client";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
