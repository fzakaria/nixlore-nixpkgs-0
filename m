From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] httm: don't install ZSH key bindings as shell completion script
Date: Tue, 03 Mar 2026 04:57:58 +0000
Message-ID: <496091.patch.891edfab3d40@nixpkgs.nixlore.dev>
In-Reply-To: <496091@nixpkgs.nixlore.dev>
References: <496091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496091/commits/891edfab3d40b8c755178edde4a5b98e9ed75ba0
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httm/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ht/httm/package.nix b/pkgs/by-name/ht/httm/package.nix
index 73eb820388ba..80b571885039 100644
--- a/pkgs/by-name/ht/httm/package.nix
+++ b/pkgs/by-name/ht/httm/package.nix
@@ -28,9 +28,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     installManPage httm.1
 
-    installShellCompletion --cmd httm \
-      --zsh scripts/httm-key-bindings.zsh
-
     for script in scripts/*.bash; do
       install -Dm755 "$script" "$out/bin/$(basename "$script" .bash)"
     done
