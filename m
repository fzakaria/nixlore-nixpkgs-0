From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rclone: move to pkgs/by-name
Date: Wed, 15 Oct 2025 18:03:39 +0000
Message-ID: <452329.patch.3de7554e67cd@nixpkgs.nixlore.dev>
In-Reply-To: <452329@nixpkgs.nixlore.dev>
References: <452329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452329/commits/3de7554e67cde1066ff8408790a4aaa89617d7af
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sync/rclone/default.nix        | 112 ------------------
 pkgs/by-name/rc/rclone/package.nix            | 112 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 112 insertions(+), 114 deletions(-)
 delete mode 100644 pkgs/applications/networking/sync/rclone/default.nix
 create mode 100644 pkgs/by-name/rc/rclone/package.nix

diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
deleted file mode 100644
index fa6fa70030d6..000000000000
--- a/pkgs/applications/networking/sync/rclone/default.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  buildPackages,
-  installShellFiles,
-  versionCheckHook,
-  makeWrapper,
-  enableCmount ? true,
-  fuse,
-  fuse3,
-  macfuse-stubs,
-  librclone,
-  nix-update-script,
-}:
-
-buildGoModule rec {
-  pname = "rclone";
-  version = "1.71.1";
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "rclone";
-    repo = "rclone";
-    tag = "v${version}";
-    hash = "sha256-CvU07yzqBtQVjNtwnOLnSwULNkDMSmNTNyLFpDYy/w4=";
-  };
-
-  vendorHash = "sha256-Hapwa+WYz6a22HauRjRUl7q0ZlwR/j/zwex0VebgC+g=";
-
-  subPackages = [ "." ];
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-  ];
-
-  buildInputs = lib.optional enableCmount (
-    if stdenv.hostPlatform.isDarwin then macfuse-stubs else fuse
-  );
-
-  tags = lib.optionals enableCmount [ "cmount" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/rclone/rclone/fs.Version=${src.tag}"
-  ];
-
-  postConfigure = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    substituteInPlace vendor/github.com/winfsp/cgofuse/fuse/host_cgo.go \
-        --replace-fail '"libfuse.so.2"' '"${lib.getLib fuse}/lib/libfuse.so.2"'
-  '';
-
-  postInstall =
-    let
-      rcloneBin =
-        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
-          "$out"
-        else
-          lib.getBin buildPackages.rclone;
-    in
-    ''
-      installManPage rclone.1
-      for shell in bash zsh fish; do
-        ${rcloneBin}/bin/rclone genautocomplete $shell rclone.$shell
-        installShellCompletion rclone.$shell
-      done
-
-      # filesystem helpers
-      ln -s $out/bin/rclone $out/bin/rclonefs
-      ln -s $out/bin/rclone $out/bin/mount.rclone
-    ''
-    +
-      lib.optionalString (enableCmount && !stdenv.hostPlatform.isDarwin)
-        # use --suffix here to ensure we don't shadow /run/wrappers/bin/fusermount3,
-        # as the setuid wrapper is required as non-root on NixOS.
-        ''
-          wrapProgram $out/bin/rclone \
-            --suffix PATH : "${lib.makeBinPath [ fuse3 ]}"
-        '';
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
-  versionCheckProgramArg = "version";
-
-  passthru = {
-    tests = {
-      inherit librclone;
-    };
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Command line program to sync files and directories to and from major cloud storage";
-    homepage = "https://rclone.org";
-    changelog = "https://github.com/rclone/rclone/blob/v${version}/docs/content/changelog.md";
-    license = lib.licenses.mit;
-    mainProgram = "rclone";
-    maintainers = with lib.maintainers; [
-      SuperSandro2000
-    ];
-  };
-}
diff --git a/pkgs/by-name/rc/rclone/package.nix b/pkgs/by-name/rc/rclone/package.nix
new file mode 100644
index 000000000000..fa6fa70030d6
--- /dev/null
+++ b/pkgs/by-name/rc/rclone/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  buildPackages,
+  installShellFiles,
+  versionCheckHook,
+  makeWrapper,
+  enableCmount ? true,
+  fuse,
+  fuse3,
+  macfuse-stubs,
+  librclone,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "rclone";
+  version = "1.71.1";
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "rclone";
+    repo = "rclone";
+    tag = "v${version}";
+    hash = "sha256-CvU07yzqBtQVjNtwnOLnSwULNkDMSmNTNyLFpDYy/w4=";
+  };
+
+  vendorHash = "sha256-Hapwa+WYz6a22HauRjRUl7q0ZlwR/j/zwex0VebgC+g=";
+
+  subPackages = [ "." ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  buildInputs = lib.optional enableCmount (
+    if stdenv.hostPlatform.isDarwin then macfuse-stubs else fuse
+  );
+
+  tags = lib.optionals enableCmount [ "cmount" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/rclone/rclone/fs.Version=${src.tag}"
+  ];
+
+  postConfigure = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    substituteInPlace vendor/github.com/winfsp/cgofuse/fuse/host_cgo.go \
+        --replace-fail '"libfuse.so.2"' '"${lib.getLib fuse}/lib/libfuse.so.2"'
+  '';
+
+  postInstall =
+    let
+      rcloneBin =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out"
+        else
+          lib.getBin buildPackages.rclone;
+    in
+    ''
+      installManPage rclone.1
+      for shell in bash zsh fish; do
+        ${rcloneBin}/bin/rclone genautocomplete $shell rclone.$shell
+        installShellCompletion rclone.$shell
+      done
+
+      # filesystem helpers
+      ln -s $out/bin/rclone $out/bin/rclonefs
+      ln -s $out/bin/rclone $out/bin/mount.rclone
+    ''
+    +
+      lib.optionalString (enableCmount && !stdenv.hostPlatform.isDarwin)
+        # use --suffix here to ensure we don't shadow /run/wrappers/bin/fusermount3,
+        # as the setuid wrapper is required as non-root on NixOS.
+        ''
+          wrapProgram $out/bin/rclone \
+            --suffix PATH : "${lib.makeBinPath [ fuse3 ]}"
+        '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
+  versionCheckProgramArg = "version";
+
+  passthru = {
+    tests = {
+      inherit librclone;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Command line program to sync files and directories to and from major cloud storage";
+    homepage = "https://rclone.org";
+    changelog = "https://github.com/rclone/rclone/blob/v${version}/docs/content/changelog.md";
+    license = lib.licenses.mit;
+    mainProgram = "rclone";
+    maintainers = with lib.maintainers; [
+      SuperSandro2000
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89a6a84456b2..409587f32711 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12364,8 +12364,6 @@ with pkgs;
     fftw = fftwSinglePrec;
   };
 
-  rclone = callPackage ../applications/networking/sync/rclone { };
-
   reaper = callPackage ../applications/audio/reaper {
     jackLibrary = libjack2; # Another option is "pipewire.jack".
     ffmpeg = ffmpeg_4-headless;
