From: "Joel Pepper" <pepper@bronze-deer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-completion-sync: add updateScript
Date: Fri, 01 May 2026 16:09:17 +0000
Message-ID: <515525.patch.301eb24cc514@nixpkgs.nixlore.dev>
In-Reply-To: <515525@nixpkgs.nixlore.dev>
References: <515525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515525/commits/301eb24cc51491909f2c0949e0f1f721483ca239
X-GitHub-Login: BronzeDeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-completion-sync/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/zs/zsh-completion-sync/package.nix b/pkgs/by-name/zs/zsh-completion-sync/package.nix
index d094b8964c78..5d309f3cb4c0 100644
--- a/pkgs/by-name/zs/zsh-completion-sync/package.nix
+++ b/pkgs/by-name/zs/zsh-completion-sync/package.nix
@@ -2,6 +2,7 @@
   stdenvNoCC,
   lib,
   fetchFromGitHub,
+  gitUpdater,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -23,6 +24,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -D zsh-completion-sync.plugin.zsh  $out/share/zsh-completion-sync/zsh-completion-sync.plugin.zsh
   '';
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
   meta = {
     description = "Automatically loads completions added dynamically to FPATH or XDG_DATA_DIRS";
     homepage = "https://github.com/BronzeDeer/zsh-completion-sync";
