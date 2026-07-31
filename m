From: "Jonathan Stucklen" <stuckj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mkvdup: init at 1.9.1
Date: Fri, 31 Jul 2026 05:17:24 +0000
Message-ID: <547640.patch.d170e3fce796@nixpkgs.nixlore.dev>
In-Reply-To: <547640@nixpkgs.nixlore.dev>
References: <547640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547640/commits/d170e3fce7960f610203fc5120ca7d8d20473b34
X-GitHub-Login: stuckj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code with Claude Opus 5 (claude-opus-5)
---
 pkgs/by-name/mk/mkvdup/package.nix | 62 ++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/mk/mkvdup/package.nix

diff --git a/pkgs/by-name/mk/mkvdup/package.nix b/pkgs/by-name/mk/mkvdup/package.nix
new file mode 100644
index 000000000000..daf90efc67ca
--- /dev/null
+++ b/pkgs/by-name/mk/mkvdup/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mkvdup";
+  version = "1.9.1";
+
+  src = fetchFromGitHub {
+    owner = "stuckj";
+    repo = "mkvdup";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BkzqzRZYlqRVwp4vqU/7hUMx6P5o73o40fLoZ6R9l6Q=";
+  };
+
+  vendorHash = "sha256-rp2M/Fe5P+ganzJ6/0c75PO9Kg38LL7+vwb6pwIOgSE=";
+
+  __structuredAttrs = true;
+
+  subPackages = [ "cmd/mkvdup" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # docs/mkvdup.1 is a template; upstream's release tooling expands these before
+  # packaging. --replace-fail so a rename upstream breaks the build loudly
+  # instead of silently shipping a man page full of placeholders.
+  postPatch = ''
+    substituteInPlace docs/mkvdup.1 \
+      --replace-fail '@PACKAGE_NAME_UPPER@' 'MKVDUP' \
+      --replace-fail '@PACKAGE_NAME@' 'mkvdup'
+  '';
+
+  postInstall = ''
+    installManPage docs/mkvdup.1
+    installShellCompletion --cmd mkvdup \
+      --bash scripts/mkvdup-completion.bash \
+      --zsh scripts/mkvdup-completion.zsh \
+      --fish scripts/mkvdup.fish
+    install -Dm755 scripts/mount.fuse.mkvdup $out/bin/mount.fuse.mkvdup
+  '';
+
+  meta = {
+    description = "MKV deduplication tool using FUSE — stores MKV files as references to source media";
+    homepage = "https://github.com/stuckj/mkvdup";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stuckj ];
+    mainProgram = "mkvdup";
+    # Left unset this defaults to every platform the Go compiler supports, which
+    # includes FreeBSD and WASI. mkvdup is a FUSE filesystem shipping a bash
+    # mount helper, and upstream builds and tests only Linux and macOS.
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
