From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscodium: add riscv64 support
Date: Sun, 04 Oct 2026 22:51:42 +0000
Message-ID: <570309.patch.fdbde4fa776c@nixpkgs.nixlore.dev>
In-Reply-To: <570309@nixpkgs.nixlore.dev>
References: <570309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570309/commits/fdbde4fa776c6c67982e19d24ef02f364e4f55f7
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/update-vscodium.sh | 1 +
 pkgs/applications/editors/vscode/vscodium.nix       | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vscode/update-vscodium.sh b/pkgs/applications/editors/vscode/update-vscodium.sh
index 49a92b9fb35a..9527099dd307 100755
--- a/pkgs/applications/editors/vscode/update-vscodium.sh
+++ b/pkgs/applications/editors/vscode/update-vscodium.sh
@@ -20,6 +20,7 @@ for i in \
     "x86_64-linux linux-x64 tar.gz" \
     "aarch64-linux linux-arm64 tar.gz" \
     "loongarch64-linux linux-loong64 tar.gz" \
+    "riscv64-linux linux-riscv64 tar.gz" \
     "aarch64-darwin darwin-arm64 zip"; do
     set -- $i
     hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri $(nix-prefetch-url "https://github.com/VSCodium/vscodium/releases/download/$latestVersion/VSCodium-$2-$latestVersion.$3"))
diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index bda4dd79d5e9..cf830ab99fbd 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -18,6 +18,7 @@ let
       aarch64-linux = "linux-arm64";
       aarch64-darwin = "darwin-arm64";
       loongarch64-linux = "linux-loong64";
+      riscv64-linux = "linux-riscv64";
     }
     .${system} or throwSystem;
 
@@ -29,6 +30,7 @@ let
       aarch64-linux = "sha256-c9h9RtTcII/hLASX3GB6qwpuK/My9UoLaCajoaoyvDQ=";
       aarch64-darwin = "sha256-8h7lJinrXjnAVdrqcBGLemBVxjmuzz2tBeGZeprYOsA=";
       loongarch64-linux = "sha256-p8hwOg5BbVvJGeQoBrgtd4gHsYmwEhsF/I+bk8gzIo4=";
+      riscv64-linux = "sha256-sAc24D+ylgYGLBBcGABJv3VXx/d4fQ/5LiKfVAP/SRU=";
     }
     .${system} or throwSystem;
 
@@ -88,6 +90,7 @@ buildVscode rec {
       "aarch64-linux"
       "aarch64-darwin"
       "loongarch64-linux"
+      "riscv64-linux"
     ];
     # requires libc.so.6 and other glibc specifics
     broken = stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isGnu;
