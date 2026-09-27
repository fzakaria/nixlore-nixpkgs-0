From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/62] isabelleComponents.bash_process: init at 2025-2
Date: Sun, 27 Sep 2026 12:05:18 +0000
Message-ID: <567461.patch.d8e67893d727@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/d8e67893d727f5a879d1b203098776dc875ee6f0
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          | 12 ++--
 .../bash_process/default.nix                  | 61 +++++++++++++++++++
 .../is/isabelleComponents/components.nix      |  1 +
 3 files changed, 68 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/bash_process/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 6154b8d93305..c7c0b1cf0781 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -70,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.csdp
     isabelleComponents.zipperposition
     isabelleComponents.nunchaku
+    isabelleComponents.bash_process
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -104,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
     echo ISABELLE_LINE_EDITOR=${rlwrap}/bin/rlwrap >>etc/settings
 
     substituteInPlace etc/components \
+      --replace-fail 'contrib/bash_process-20240326' '${isabelleComponents.bash_process.settings}' \
       --replace-fail 'contrib/csdp-6.1.1-1' '${isabelleComponents.csdp.settings}' \
       --replace-fail 'contrib/cvc5-1.2.0-1' '${isabelleComponents.cvc5.settings}' \
       --replace-fail 'contrib/e-3.2' '${isabelleComponents.e.settings}' \
@@ -117,10 +119,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/vscodium-${isabelleComponents.vscodium.version}' '${isabelleComponents.vscodium.settings}' \
       --replace-fail 'contrib/zipperposition-2.1-1' '${isabelleComponents.zipperposition.settings}'
 
-    rm -rf contrib/csdp-6.1.1-1 contrib/cvc5-1.2.0-1 contrib/e-3.2 contrib/jdk-21.0.9 \
-           contrib/nunchaku-0.5 contrib/polyml-5.9.2-2 contrib/spass-3.8ds-2 \
-           contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* \
-           contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1
+    rm -rf contrib/bash_process-20240326 contrib/csdp-6.1.1-1 contrib/cvc5-1.2.0-1 \
+           contrib/e-3.2 contrib/jdk-21.0.9 contrib/nunchaku-0.5 contrib/polyml-5.9.2-2 \
+           contrib/spass-3.8ds-2 contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 \
+           contrib/vscodium-* contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
@@ -139,8 +141,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/z3-${isabelleComponents.z3.version}' '${isabelleComponents.z3.settings}'
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
-    patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) contrib/bash_process-*/${platform}/bash_process
-
     for d in contrib/kodkodi-*/jni/${platform}; do
       patchelf --set-rpath "${
         lib.concatStringsSep ":" [
diff --git a/pkgs/by-name/is/isabelleComponents/bash_process/default.nix b/pkgs/by-name/is/isabelleComponents/bash_process/default.nix
new file mode 100644
index 000000000000..39d9458c812e
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/bash_process/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  perl,
+  writeTextFile,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bash_process";
+  version = "2025-2";
+
+  src = fetchFromGitHub {
+    owner = "isabelle-prover";
+    repo = "mirror-isabelle";
+    rev = "8d9ad3f2984ab945542dad1a0802f0c1b0517337";
+    hash = "sha256-/akl9akzL4DFKyZYW7WGLTx20QQiogoNYz1rw79f0o0=";
+  };
+
+  nativeBuildInputs = [
+    perl
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Source code is hidden in a scala file, and unpacked when built with
+    # `isabelle component_bash_process`
+    # However, this requires the bash_process to already be built...
+    ${perl}/bin/perl -e 'local $/ = undef; while (<>) { if (/"""(.*?)"""/s) { print "$1"; } }' \
+      "src/Pure/Admin/component_bash_process.scala" > bash_process.c
+    cc -Wall bash_process.c -o bash_process
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 bash_process $out/bin/bash_process
+
+    runHook postInstall
+  '';
+
+  passthru.settings = writeTextFile {
+    name = "bash_process-settings";
+    text = ''
+      ISABELLE_BASH_PROCESS_HOME="${finalAttrs.finalPackage}"
+      ISABELLE_BASH_PROCESS="$ISABELLE_BASH_PROCESS_HOME/bin/bash_process"
+    '';
+    destination = "/etc/settings";
+  };
+
+  meta = {
+    description = "Bash process with separate process group id";
+    homepage = "https://isabelle.in.tum.de/";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 6a1b47a1aa81..194f4100726f 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -5,6 +5,7 @@ lib.makeScope newScope (self: {
   addSettings = self.callPackage ./add-settings.nix { };
 
   # Components
+  bash_process = self.callPackage ./bash_process { };
   csdp = self.callPackage ./csdp { };
   cvc5 = self.callPackage ./cvc5 { };
   e = self.callPackage ./e { };
