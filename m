From: "0xCCF4" <0xccf4-git-commit@lenzentech.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] photo-sort: init at 0.3.3
Date: Sun, 19 Apr 2026 16:33:56 +0000
Message-ID: <511488.patch.d0072c151984@nixpkgs.nixlore.dev>
In-Reply-To: <511488@nixpkgs.nixlore.dev>
References: <511488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511488/commits/d0072c151984c00c8763a3a5efd6afbb6ec95cb4
X-GitHub-Login: 0xCCF4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photo-sort/package.nix | 67 ++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ph/photo-sort/package.nix

diff --git a/pkgs/by-name/ph/photo-sort/package.nix b/pkgs/by-name/ph/photo-sort/package.nix
new file mode 100644
index 000000000000..2dea2244a0c3
--- /dev/null
+++ b/pkgs/by-name/ph/photo-sort/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  nix-update-script,
+  ffmpeg,
+  installShellFiles,
+
+  withVideoSupport ? true,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "photo-sort";
+  version = "0.3.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "0xCCF4";
+    repo = "PhotoSort";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1YG0bEhXLhosgmuyJtOAOn4GMHVwCayLR2xtxLi7rnw=";
+  };
+
+  cargoHash = "sha256-LL2oUN08YQiRKRebmggjLrgofYNmj4HQi5PB83YJuIo=";
+
+  cargoBuildFlags = lib.optional withVideoSupport "--features=video";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = lib.optional withVideoSupport ffmpeg.dev;
+
+  postInstall = ''
+    mv $out/bin/photo_sort $out/bin/photo-sort || true
+    BIN=$out/bin/photo-sort
+
+    mkdir -p man
+    BUILD_MANPAGE=man $BIN
+
+    mkdir -p completions
+    BUILD_SHELL=bash $BIN > completions/photo-sort.bash
+    BUILD_SHELL=fish $BIN > completions/photo-sort.fish
+    BUILD_SHELL=zsh $BIN > completions/_photo-sort
+
+    installShellCompletion --cmd photo-sort \
+      --bash completions/photo-sort.bash \
+      --fish completions/photo-sort.fish \
+      --zsh completions/_photo-sort
+
+    installManPage man/*
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A tool to rename/move/copy/hardlink/symlink and sort photos/videos by its EXIF date/metadata.";
+    homepage = "https://github.com/0xCCF4/PhotoSort";
+    changelog = "https://github.com/0xCCF4/PhotoSort/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ _0xCCF4 ];
+    mainProgram = "photo-sort";
+  };
+})
