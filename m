From: "Muddyblack" <70057554+Muddyblack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixdatifier-cli: init at 2.2.0
Date: Wed, 14 Oct 2026 21:49:20 +0000
Message-ID: <574161.patch.ca971b8354b2@nixpkgs.nixlore.dev>
In-Reply-To: <574161@nixpkgs.nixlore.dev>
References: <574161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574161/commits/ca971b8354b2f59a63d71b7dc43cacec227599e0
X-GitHub-Login: Muddyblack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ni/nixdatifier-cli/package.nix | 105 ++++++++++++++++++++
 1 file changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixdatifier-cli/package.nix

diff --git a/pkgs/by-name/ni/nixdatifier-cli/package.nix b/pkgs/by-name/ni/nixdatifier-cli/package.nix
new file mode 100644
index 000000000000..21ef372e52bb
--- /dev/null
+++ b/pkgs/by-name/ni/nixdatifier-cli/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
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
+  libnotify,
+  direnv,
+  fzf,
+  chafa,
+}:
+
+let
+  runtime = [
+    bash
+    jq
+    git
+    curl
+    coreutils
+    util-linux
+    findutils
+    gnugrep
+    gnused
+    gawk
+    libnotify
+    direnv
+    fzf
+    chafa
+  ];
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "nixdatifier-cli";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Muddyblack";
+    repo = "nixdatifier";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9ALm8Cp7vxlpx3VdT5HgIaoPnD42C86u7SVppFpxi8o=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/package";
+
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    dest="$out/share/nixdatifier/package"
+    mkdir -p "$dest/contents" "$out/bin"
+    cp metadata.json icon-emblem.png icon-emblem.svg "$dest/"
+    install -Dm644 icon-emblem.svg "$out/share/icons/hicolor/scalable/apps/nixdatifier.svg"
+    cp -r contents/tools contents/code contents/icons "$dest/contents/"
+    for shell in bash zsh fish; do
+      ${lib.getExe bash} contents/tools/sh/nixdatifier completion $shell > nixdatifier.$shell
+    done
+    installShellCompletion --cmd nixdatifier \
+      --bash nixdatifier.bash --zsh nixdatifier.zsh --fish nixdatifier.fish
+    # Appended, so the nix and sudo already on the system always win.
+    for helper in "$dest"/contents/tools/sh/*; do
+      if [[ -x "$helper" ]]; then
+        wrapProgram "$helper" --suffix PATH : ${lib.makeBinPath runtime}
+      fi
+    done
+    ln -s "$dest/contents/tools/sh/nixdatifier" "$out/bin/nixdatifier"
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/nixdatifier --version
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command line and terminal view for NixOS generations, flake updates, cleanup and dev environments";
+    homepage = "https://github.com/Muddyblack/nixdatifier";
+    changelog = "https://github.com/Muddyblack/nixdatifier/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "nixdatifier";
+    maintainers = with lib.maintainers; [ muddyblack ];
+    # Both packages install bin/nixdatifier; lose the conflict to the window app.
+    priority = 10;
+  };
+})
