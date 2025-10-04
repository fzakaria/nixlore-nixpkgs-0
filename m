From: "Kosumi" <chankocyo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update package uv to have uvx alias
Date: Sat, 04 Oct 2025 20:22:17 +0000
Message-ID: <448616.patch.8f4e59964a8a@nixpkgs.nixlore.dev>
In-Reply-To: <448616@nixpkgs.nixlore.dev>
References: <448616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448616/commits/8f4e59964a8a3327512ae3bfc417be197eef3993
X-GitHub-Login: kosumic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uv/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index b3030520b1da..5f01863804b8 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -52,6 +52,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --bash <(${emulator} $out/bin/uv generate-shell-completion bash) \
         --fish <(${emulator} $out/bin/uv generate-shell-completion fish) \
         --zsh <(${emulator} $out/bin/uv generate-shell-completion zsh)
+        
+        # Add uvx alias
+        mkdir -p $out/bin
+        cat > $out/bin/uvx <<'EOF'
+        #!/usr/bin/env bash
+        exec "$out/bin/uv" tool run "$@"
+        EOF
+        chmod +x $out/bin/uvx
     ''
   );
 
