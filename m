From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zsh-completion-sync: init at 0.3.3
Date: Mon, 13 Oct 2025 14:52:49 +0000
Message-ID: <451695.patch.60da627bb15b@nixpkgs.nixlore.dev>
In-Reply-To: <451695@nixpkgs.nixlore.dev>
References: <451695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451695/commits/60da627bb15b895f633c666de55cfe4ce8d906d0
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zs/zsh-completion-sync/package.nix        | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/zs/zsh-completion-sync/package.nix

diff --git a/pkgs/by-name/zs/zsh-completion-sync/package.nix b/pkgs/by-name/zs/zsh-completion-sync/package.nix
new file mode 100644
index 000000000000..d094b8964c78
--- /dev/null
+++ b/pkgs/by-name/zs/zsh-completion-sync/package.nix
@@ -0,0 +1,36 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "zsh-completion-sync";
+  version = "0.3.3";
+
+  src = fetchFromGitHub {
+    owner = "BronzeDeer";
+    repo = "zsh-completion-sync";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-GTW4nLVW1/09aXNnZJuKs12CoalzWGKB79VsQ2a2Av4=";
+  };
+
+  strictDeps = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    install -D zsh-completion-sync.plugin.zsh  $out/share/zsh-completion-sync/zsh-completion-sync.plugin.zsh
+  '';
+
+  meta = {
+    description = "Automatically loads completions added dynamically to FPATH or XDG_DATA_DIRS";
+    homepage = "https://github.com/BronzeDeer/zsh-completion-sync";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      ambroisie
+      BronzeDeer
+    ];
+  };
+})
