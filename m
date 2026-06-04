From: "Joel Holdsworth" <joel@airwebreathe.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-surgeon: init at 0.1.17
Date: Thu, 04 Jun 2026 17:39:35 +0000
Message-ID: <528046.patch.2df07b04e8a5@nixpkgs.nixlore.dev>
In-Reply-To: <528046@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046/commits/2df07b04e8a52218289518581d13cc768773cb65
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/gi/git-surgeon/package.nix | 55 +++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-surgeon/package.nix

diff --git a/pkgs/by-name/gi/git-surgeon/package.nix b/pkgs/by-name/gi/git-surgeon/package.nix
new file mode 100644
index 000000000000..1aa23f428629
--- /dev/null
+++ b/pkgs/by-name/gi/git-surgeon/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  git,
+  nix-update-script,
+  python3,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "git-surgeon";
+  version = "0.1.17";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "raine";
+    repo = "git-surgeon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SeXHYZwhwvkYxFHW694Cp1VKKeehxgOdfKqShuPI7M4=";
+  };
+
+  cargoHash = "sha256-PbhASsdDxmVcIzV+oHIbpX70zjSeNvkwGcbhQRi88rE=";
+
+  nativeCheckInputs = [
+    git
+    (python3.withPackages (p: [
+      p.pytest
+      p.pytest-xdist
+    ]))
+    writableTmpDirAsHomeHook
+  ];
+
+  postCheck = ''
+    export GIT_CONFIG_GLOBAL=$(mktemp)
+    git config --global init.defaultBranch main
+    mkdir -p target/debug
+    ln -s "$(pwd)/target/${stdenv.hostPlatform.rust.rustcTarget}/release/git-surgeon" target/debug/git-surgeon
+    pytest tests/ -x
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Git primitives for autonomous coding agents";
+    homepage = "https://github.com/raine/git-surgeon";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jhol ];
+    mainProgram = "git-surgeon";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
