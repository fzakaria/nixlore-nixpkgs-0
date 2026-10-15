From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tatr: init at 0-unstable-2026-11-24
Date: Thu, 15 Oct 2026 14:37:30 +0000
Message-ID: <574480.patch.6a9fd01e6ed8@nixpkgs.nixlore.dev>
In-Reply-To: <574480@nixpkgs.nixlore.dev>
References: <574480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574480/commits/6a9fd01e6ed8a9179be4a6769de3a1656ebb7deb
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tatr/package.nix | 102 +++++++++++++++++++++++++++++++
 1 file changed, 102 insertions(+)
 create mode 100644 pkgs/by-name/ta/tatr/package.nix

diff --git a/pkgs/by-name/ta/tatr/package.nix b/pkgs/by-name/ta/tatr/package.nix
new file mode 100644
index 000000000000..6863df5ffd4e
--- /dev/null
+++ b/pkgs/by-name/ta/tatr/package.nix
@@ -0,0 +1,102 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+  runCommand,
+  lib,
+}:
+
+let
+  smallHash = revision: builtins.substring 0 12 revision;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tatr";
+  version = "0-unstable-2026-11-24";
+
+  src = fetchFromGitHub {
+    owner = "tsoding";
+    repo = "tatr";
+    rev = "ff3c1c7e99b7bbd34afd0f76bbd442e339669fda";
+    hash = "sha256-tIp976L6dkiQXic7ycgj03kyGd2z7fxJOPtNysDQCS8=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postPatch = ''
+    substituteInPlace thirdparty/nob.h \
+      --replace-fail 'if (!nob_cmd_run(&cmd, .stdout_path = git_status_txt_path)) {' \
+                     'cmd = (Nob_Cmd){0}; if (false) {'
+    substituteInPlace thirdparty/nob.h \
+      --replace-fail 'if (!nob_cmd_run(&cmd, .stdout_path = git_hash_txt_path)) {' \
+                     'cmd = (Nob_Cmd){0}; if (false) {'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir build
+    echo "" > build/git_status.txt
+    echo "${smallHash finalAttrs.src.rev}" > build/git_hash.txt
+
+    cc -o nob nob.c
+    ./nob -test # This command builds executable first and then runs tests
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mv ./build/tatr $out/bin/tatr
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  preVersionCheck = ''
+    export version="${smallHash finalAttrs.src.rev}"
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
+
+    tests = {
+      simple-test = runCommand "tatr-simple-test" { nativeBuildInputs = [ finalAttrs.finalPackage ]; } ''
+        tatr init
+        if [[ ! -f ./tasks/README.md ]]; then
+          echo "./tasks/README.md doesn't exist"
+          exit 1
+        fi
+
+        tatr new Foo
+        grep -q -E "^# Foo$" ./tasks/*/TASK.md \
+          || (echo "Could not find title Foo in TASK.md file" >&2 && exit 2)
+
+        sleep 1 # Needed to make sure next task will have a different ID
+        tatr new Bar
+        tatr ls > tatr-ls-output.txt
+        grep -q -E "TASK\.md:1: OPEN \[PRIORITY: 100\] Foo$" tatr-ls-output.txt \
+          || (echo "Could not find Foo task in \`tatr ls\` output" >&2 && exit 3)
+        grep -q -E "TASK\.md:1: OPEN \[PRIORITY: 100\] Bar$" tatr-ls-output.txt \
+          || (echo "Could not find Bar task in \`tatr ls\` output" >&2 && exit 4)
+
+        touch $out
+      '';
+    };
+  };
+
+  meta = {
+    homepage = "https://github.com/tsoding/tatr";
+    description = "Command line task tracker";
+    mainProgram = "tatr";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ DimitarNestorov ];
+  };
+})
