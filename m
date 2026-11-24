From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] _0wm-server: init at 0-unstable-2026-09-24
Date: Tue, 24 Nov 2026 11:32:28 +0000
Message-ID: <592528.patch.56efa15659bb@nixpkgs.nixlore.dev>
In-Reply-To: <592528@nixpkgs.nixlore.dev>
References: <592528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592528/commits/56efa15659bbc3056fa880f54408e323a1c9494e
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated and adapted from:
https://github.com/ngi-nix/ngipkgs/blob/e743e792ea/pkgs/by-name/_0wm-server/0wm-server.nix

Assisted-By: `DeepSeek V4.1 Flash 1017` in debugging the Irmin issue.
---
 .../by-name/_0/_0wm-server/ap-mock-server.nix |  54 +++++++++
 pkgs/by-name/_0/_0wm-server/package.nix       | 110 ++++++++++++++++++
 2 files changed, 164 insertions(+)
 create mode 100644 pkgs/by-name/_0/_0wm-server/ap-mock-server.nix
 create mode 100644 pkgs/by-name/_0/_0wm-server/package.nix

diff --git a/pkgs/by-name/_0/_0wm-server/ap-mock-server.nix b/pkgs/by-name/_0/_0wm-server/ap-mock-server.nix
new file mode 100644
index 000000000000..de39c205e2f6
--- /dev/null
+++ b/pkgs/by-name/_0/_0wm-server/ap-mock-server.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  python3,
+  _0wm-server,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "0wm-ap-mock";
+  version = "0-unstable-2026-02-26";
+
+  src = fetchFromGitHub {
+    owner = "lab0-cc";
+    repo = "0WM-AP-Mock";
+    rev = "4a61e6cfdd103a69bc861899eae58336ab572159";
+    hash = "sha256-VVc/ZI+F8EGzKj3JCaKr1bHxROEUBE0hiZ2mnvemSlg=";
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
+    makeWrapper ${python3.interpreter} $out/bin/0wm-ap-mock \
+      --set-default "AP_MOCK_ADDRESS" "127.0.0.1" \
+      --set-default "AP_MOCK_PORT" "8003" \
+      --add-flags "server.py" \
+      --add-flags '$AP_MOCK_PORT' \
+      --chdir $out
+  '';
+
+  meta = {
+    description = "Mock Zyxel AP server";
+    homepage = "https://github.com/lab0-cc/0WM-AP-Mock";
+    mainProgram = "0wm-ap-mock";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    inherit (_0wm-server.meta)
+      maintainers
+      teams
+      ;
+  };
+})
diff --git a/pkgs/by-name/_0/_0wm-server/package.nix b/pkgs/by-name/_0/_0wm-server/package.nix
new file mode 100644
index 000000000000..8718d01e6e7f
--- /dev/null
+++ b/pkgs/by-name/_0/_0wm-server/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch2,
+  makeWrapper,
+  writableTmpDirAsHomeHook,
+
+  # dependencies
+  ocamlPackages,
+  libpng,
+
+  # passthru
+  callPackage,
+  nix-update-script,
+  nixosTests,
+}:
+
+let
+  # TODO: remove when irmin>3.11.0
+  ocamlPackages' = ocamlPackages.overrideScope (
+    final: prev: {
+      irmin = prev.irmin.overrideAttrs (oldAttrs: {
+        patches = (oldAttrs.patches or [ ]) ++ [
+          # 0WM uses branch names like "scans/<uuid>", but Irmin 3.11.0 rejects '/'
+          (fetchpatch2 {
+            name = "add-slash-to-allowed-branch-characters.patch";
+            url = "https://github.com/mirage/irmin/commit/4998815cbc7b6e93bb80fac855da87764e8e3c99.patch?full_index=1";
+            hash = "sha256-OxDS1UBDLecuAYSuSHEwyXwc8bJ6QZRqZVEBn2rfz54=";
+          })
+        ];
+      });
+    }
+  );
+in
+
+ocamlPackages'.buildDunePackage (finalAttrs: {
+  pname = "0wm-server";
+  version = "0-unstable-2026-09-24";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  duneVersion = "3";
+
+  src = fetchFromGitHub {
+    owner = "lab0-cc";
+    repo = "0WM-Server";
+    rev = "aaf0895c210b77e53dd51ef1d8ae6543cd539c9a";
+    hash = "sha256-5CG5kTKNCrlh0i9/Ep1AChNR0U/ytDffQSajc053S0s=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = [
+    libpng
+  ]
+  ++ (with ocamlPackages'; [
+    base64
+    camlimages
+    cmdliner
+    domainslib
+    dream
+    ezjsonm
+    gendarme-csv
+    gendarme-ezjsonm
+    gendarme-toml
+    gendarme-yaml
+    irmin-git
+    lwt_ppx
+    ppx_marshal
+    uuidm
+  ]);
+
+  postBuild = ''
+    dune build src/zwm{,d}.exe
+  '';
+
+  postInstall = ''
+    mkdir -p $out/{bin,share/0wm}
+
+    cp -r _build/default/src/zwm.exe $out/bin/0wm
+    cp -r _build/default/src/zwmd.exe $out/bin/0wmd
+
+    cp -r static swagger $out/share/0wm
+  '';
+
+  passthru = {
+    tests = nixosTests._0wm;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version=branch"
+        "--version-regex=(0-unstable-.*)"
+        "--subpackage=ap-mock"
+      ];
+    };
+    ap-mock = callPackage ./ap-mock-server.nix { };
+  };
+
+  meta = {
+    description = "0WM Server";
+    homepage = "https://github.com/lab0-cc/0WM-Server";
+    mainProgram = "0wmd";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
