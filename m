From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lanzaboote-tool: re-init at 1.2.0
Date: Tue, 03 Mar 2026 02:26:11 +0000
Message-ID: <496059.patch.5863c98be03e@nixpkgs.nixlore.dev>
In-Reply-To: <496059@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059/commits/5863c98be03ea08d34a57cf3f49d77302667d403
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lanzaboote-tool/package.nix   | 77 +++++++++++++++++++
 .../by-name/la/lanzaboote-tool/tests/help.nix | 12 +++
 pkgs/top-level/aliases.nix                    |  1 -
 3 files changed, 89 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/la/lanzaboote-tool/package.nix
 create mode 100644 pkgs/by-name/la/lanzaboote-tool/tests/help.nix

diff --git a/pkgs/by-name/la/lanzaboote-tool/package.nix b/pkgs/by-name/la/lanzaboote-tool/package.nix
new file mode 100644
index 000000000000..e9af132d0702
--- /dev/null
+++ b/pkgs/by-name/la/lanzaboote-tool/package.nix
@@ -0,0 +1,77 @@
+{
+  binutils-unwrapped,
+  callPackage,
+  fetchFromGitHub,
+  lib,
+  makeBinaryWrapper,
+  nix-update-script,
+  pkgsCross,
+  rustPlatform,
+  sbsigntool,
+  stdenv,
+  systemd,
+  uefi-stub ? pkgsCross."${stdenv.hostPlatform.qemuArch}-unknown-uefi".lanzaboote-uefi-stub,
+}:
+
+let
+  runtimeDeps = [
+    binutils-unwrapped
+    sbsigntool
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lanzaboote-tool";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "lanzaboote";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sr4Kfp6yaXUeyKL6n0Y8/ElcR3momIRC20HFc+LF22s=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/rust/tool";
+  cargoHash = "sha256-ljBPmdpgsG00OuOfXxXIswUpDPcdc/kPUzrAQlHJNS4=";
+
+  env.TEST_SYSTEMD = systemd;
+  doCheck = lib.meta.availableOn stdenv.hostPlatform systemd;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  postInstall = ''
+    # Clean PATH to only contain what we need to do objcopy
+    makeWrapper $out/bin/lzbt-systemd $out/bin/lzbt \
+      --prefix PATH : ${lib.makeBinPath runtimeDeps} \
+      --set LANZABOOTE_STUB ${lib.getExe uefi-stub} \
+      ;
+  '';
+
+  nativeCheckInputs = runtimeDeps;
+
+  passthru = {
+    lanzaboote-uefi-stub = uefi-stub;
+    updateScript = nix-update-script { };
+
+    tests.help = callPackage ./tests/help.nix { };
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Lanzaboote UEFI tooling for UEFI Secure Boot enablement on NixOS systems";
+    homepage = "https://github.com/nix-community/lanzaboote";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "lzbt";
+    maintainers = with lib.maintainers; [
+      raitobezarius
+      ThinkChaos
+    ];
+    # Others might work but are untested ATM
+    platforms = [
+      "x86_64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/la/lanzaboote-tool/tests/help.nix b/pkgs/by-name/la/lanzaboote-tool/tests/help.nix
new file mode 100644
index 000000000000..ae34ccea757a
--- /dev/null
+++ b/pkgs/by-name/la/lanzaboote-tool/tests/help.nix
@@ -0,0 +1,12 @@
+{
+  lib,
+  lanzaboote-tool,
+  runCommand,
+}:
+runCommand "help" { } ''
+  set -euo pipefail
+
+  ${lib.getExe lanzaboote-tool} --help
+
+  touch $out
+''
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 47818725c470..2b3ea7952b2b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1421,7 +1421,6 @@ mapAliases {
   languageMachines.timblserver = timblserver; # Added 2025-10-7
   languageMachines.ucto = ucto; # Added 2025-10-7
   languageMachines.uctodata = uctodata; # Added 2025-10-7
-  lanzaboote-tool = throw "lanzaboote-tool has been removed due to lack of integration maintenance with nixpkgs. Consider using the Nix expressions provided by https://github.com/nix-community/lanzaboote"; # Added 2025-07-23
   larswm = throw "'larswm' has been removed, as it is unmaintained upstream"; # Added 2026-05-24
   larynx = throw "'larynx' has been renamed to/replaced by 'piper-tts'"; # Converted to throw 2025-10-27
   lash = throw "'lash' has been removed, as it is unmaintained upstream"; # Added 2026-01-02
