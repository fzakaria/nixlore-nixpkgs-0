From: "Giorgio Gallo" <giorgio.gallo@bitnic.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-cli: mitigate upstream issue 629
Date: Mon, 28 Sep 2026 11:34:44 +0000
Message-ID: <567839.patch.e3d3a03c50c7@nixpkgs.nixlore.dev>
In-Reply-To: <567839@nixpkgs.nixlore.dev>
References: <567839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567839/commits/e3d3a03c50c7cff04d6bdc6a4e505535684b5490
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo-cli/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-cli/package.nix b/pkgs/by-name/fo/forgejo-cli/package.nix
index 7c6aa1cb7642..467f55d28cbc 100644
--- a/pkgs/by-name/fo/forgejo-cli/package.nix
+++ b/pkgs/by-name/fo/forgejo-cli/package.nix
@@ -45,11 +45,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     BUILD_TYPE = "nixpkgs";
   };
 
+  # The `grep -v ...` in the completion commands below mitigate a forgejo-cli issue
+  # that, as of forgejo-cli 0.6.0, causes the `completion` command to output extra text.
+  # see: https://codeberg.org/forgejo-contrib/forgejo-cli/issues/629
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd fj \
-      --bash <($out/bin/fj completion bash) \
-      --fish <($out/bin/fj completion fish) \
-      --zsh <($out/bin/fj completion zsh)
+      --bash <($out/bin/fj completion bash | grep -v '^Could not find keys file. Creating a new file.$') \
+      --fish <($out/bin/fj completion fish | grep -v '^Could not find keys file. Creating a new file.$') \
+      --zsh  <($out/bin/fj completion zsh  | grep -v '^Could not find keys file. Creating a new file.$')
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
