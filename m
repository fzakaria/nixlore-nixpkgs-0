From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] comma: Remove now unnecessary manual , completion
Date: Tue, 01 Sep 2026 15:16:53 +0000
Message-ID: <558832.patch.a649bdccaafd@nixpkgs.nixlore.dev>
In-Reply-To: <558832@nixpkgs.nixlore.dev>
References: <558832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558832/commits/a649bdccaafdd847cd7974063fda8f38a21dd3e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comma/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/co/comma/package.nix b/pkgs/by-name/co/comma/package.nix
index 98b257b98cf5..ce5265eada53 100644
--- a/pkgs/by-name/co/comma/package.nix
+++ b/pkgs/by-name/co/comma/package.nix
@@ -64,15 +64,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --bash <(${emulator} $out/bin/comma --print-completions bash) \
         --fish <(${emulator} $out/bin/comma --print-completions fish) \
         --zsh <(${emulator} $out/bin/comma --print-completions zsh)
-
-      # TODO: Add , to other shells too
-      cat >>$out/share/zsh/site-functions/_comma <<'EOF'
-        if [ "$funcstack[1]" = "_comma" ]; then
-            _comma "$@"
-        else
-            compdef _comma ,
-        fi
-      EOF
     '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
