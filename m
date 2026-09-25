From: "Ryan Cao" <hello@ryanccn.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comma: install shell completions for ,
Date: Fri, 25 Sep 2026 08:44:24 +0000
Message-ID: <566766.patch.930db893dac5@nixpkgs.nixlore.dev>
In-Reply-To: <566766@nixpkgs.nixlore.dev>
References: <566766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566766/commits/930db893dac511aff98394e3175c59593b1fec4a
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comma/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/co/comma/package.nix b/pkgs/by-name/co/comma/package.nix
index ce5265eada53..9d42164a537d 100644
--- a/pkgs/by-name/co/comma/package.nix
+++ b/pkgs/by-name/co/comma/package.nix
@@ -64,6 +64,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --bash <(${emulator} $out/bin/comma --print-completions bash) \
         --fish <(${emulator} $out/bin/comma --print-completions fish) \
         --zsh <(${emulator} $out/bin/comma --print-completions zsh)
+
+      installShellCompletion --cmd , \
+        --bash <(${emulator} $out/bin/, --print-completions bash) \
+        --fish <(${emulator} $out/bin/, --print-completions fish) \
+        --zsh <(${emulator} $out/bin/, --print-completions zsh)
     '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
