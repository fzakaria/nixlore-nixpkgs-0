From: "Muddyblack" <70057554+Muddyblack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixdatifier: init at 2.2.0
Date: Wed, 14 Oct 2026 21:49:19 +0000
Message-ID: <574161.patch.2d08c73f55eb@nixpkgs.nixlore.dev>
In-Reply-To: <574161@nixpkgs.nixlore.dev>
References: <574161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574161/commits/2d08c73f55eb341bd411804b858dc8852e96f508
X-GitHub-Login: Muddyblack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ni/nixdatifier/package.nix | 102 ++++++++++++++++++++++++
 1 file changed, 102 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixdatifier/package.nix

diff --git a/pkgs/by-name/ni/nixdatifier/package.nix b/pkgs/by-name/ni/nixdatifier/package.nix
new file mode 100644
index 000000000000..de366e900fb7
--- /dev/null
+++ b/pkgs/by-name/ni/nixdatifier/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  installShellFiles,
+  bash,
+  nix-update-script,
+  jq,
+  git,
+  curl,
+  coreutils,
+  util-linux,
+  findutils,
+  gnugrep,
+  gnused,
+  gawk,
+  inotify-tools,
+  libnotify,
+  direnv,
+  fzf,
+  chafa,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nixdatifier";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Muddyblack";
+    repo = "nixdatifier";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9ALm8Cp7vxlpx3VdT5HgIaoPnD42C86u7SVppFpxi8o=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/standalone";
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+    installShellFiles
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtsvg
+  ];
+
+  qtWrapperArgs = [
+    "--suffix PATH : ${
+      lib.makeBinPath [
+        bash
+        jq
+        git
+        curl
+        coreutils
+        util-linux
+        findutils
+        gnugrep
+        gnused
+        gawk
+        inotify-tools
+        libnotify
+        direnv
+        fzf
+        chafa
+      ]
+    }"
+  ];
+
+  postInstall = ''
+    for shell in bash zsh fish; do
+      ${lib.getExe bash} $out/share/nixdatifier/package/contents/tools/sh/nixdatifier completion $shell > nixdatifier.$shell
+    done
+    installShellCompletion --cmd nixdatifier \
+      --bash nixdatifier.bash --zsh nixdatifier.zsh --fish nixdatifier.fish
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    export HOME=$TMPDIR QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software NIXDATIFIER_SMOKE_TEST=1 XDG_RUNTIME_DIR=$TMPDIR
+    $out/bin/nixdatifier --version
+    $out/bin/nixdatifier 2>&1 | tee smoke.log
+    grep -q NIXDATIFIER_HOST_LOADED smoke.log
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "NixOS generations, package diffs, flake updates and dev environments in a tray app, with a terminal view";
+    homepage = "https://github.com/Muddyblack/nixdatifier";
+    changelog = "https://github.com/Muddyblack/nixdatifier/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "nixdatifier";
+    maintainers = with lib.maintainers; [ muddyblack ];
+  };
+})
