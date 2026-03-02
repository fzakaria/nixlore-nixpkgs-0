From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf-zsh-plugin: init at 1.0.0-unstable-2025-12-15
Date: Mon, 02 Mar 2026 20:14:16 +0000
Message-ID: <495937.patch.0ae40dd10413@nixpkgs.nixlore.dev>
In-Reply-To: <495937@nixpkgs.nixlore.dev>
References: <495937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495937/commits/0ae40dd10413e0c74614d16e5e1d11014b48366a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e2f7f60424075990a66d62087c6a40a29d7c540)
---
 pkgs/by-name/fz/fzf-zsh-plugin/package.nix | 43 ++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/fz/fzf-zsh-plugin/package.nix

diff --git a/pkgs/by-name/fz/fzf-zsh-plugin/package.nix b/pkgs/by-name/fz/fzf-zsh-plugin/package.nix
new file mode 100644
index 000000000000..08c059bb8baa
--- /dev/null
+++ b/pkgs/by-name/fz/fzf-zsh-plugin/package.nix
@@ -0,0 +1,43 @@
+{
+  bash,
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  zsh,
+}:
+
+stdenv.mkDerivation {
+  pname = "fzf-zsh-plugin";
+  version = "1.0.0-unstable-2025-12-15";
+
+  src = fetchFromGitHub {
+    owner = "unixorn";
+    repo = "fzf-zsh-plugin";
+    rev = "cdd9d5cc3b41a3a390a0fb8605c40de652da6309";
+    hash = "sha256-i6qoaMWVofhD3K6/RaaNatzA2aokiNQ5ilqmahprJFU=";
+  };
+
+  strictDeps = true;
+
+  buildInputs = [
+    bash
+    zsh
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D fzf-settings.zsh $out/share/zsh/fzf-zsh-plugin/fzf-settings.zsh
+    install -D fzf-zsh-plugin.plugin.zsh $out/share/zsh/fzf-zsh-plugin/fzf-zsh-plugin.plugin.zsh
+    mkdir -p $out/bin
+    cp -r bin/* $out/bin/
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/unixorn/fzf-zsh-plugin";
+    description = "ZSH plugin to enable fzf searches of a lot more stuff - docker, tmux, homebrew and more";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.eymeric ];
+    platforms = lib.platforms.all;
+  };
+}
