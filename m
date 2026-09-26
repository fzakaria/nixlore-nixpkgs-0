From: "Bart Louwers" <bart@emeel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: install complete package layout
Date: Sat, 26 Sep 2026 09:09:17 +0000
Message-ID: <567108.patch.ecb93b61d0e4@nixpkgs.nixlore.dev>
In-Reply-To: <567108@nixpkgs.nixlore.dev>
References: <567108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567108/commits/ecb93b61d0e442530070bb2bbd9e53ede4be5c32
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/co/codex/package.nix | 30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index a57aecab1feb..30e2def1e304 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -18,7 +18,6 @@
     inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8SrcBinding;
   },
   lld,
-  makeBinaryWrapper,
   nix-update-script,
   pkg-config,
   openssl,
@@ -77,7 +76,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cmake
     gitMinimal
     installShellFiles
-    makeBinaryWrapper
     pkg-config
   ];
 
@@ -120,19 +118,33 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # the future once this software stabilizes.
   doCheck = false;
 
-  postInstall = lib.optionalString installShellCompletions ''
+  postInstall = ''
+    install -Dm644 ${
+      builtins.toFile "codex-package.json" (
+        builtins.toJSON {
+          layoutVersion = 1;
+          version = finalAttrs.version;
+          target = stdenv.hostPlatform.rust.rustcTarget;
+          variant = "codex";
+          entrypoint = "bin/codex";
+          resourcesDir = "codex-resources";
+          pathDir = "codex-path";
+        }
+      )
+    } $out/codex-package.json
+    install -Dm755 ${lib.getExe ripgrep} $out/codex-path/rg
+    install -d $out/codex-resources
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -m755 ${lib.getExe bubblewrap} $out/codex-resources/bwrap
+    ''}
+  ''
+  + lib.optionalString installShellCompletions ''
     installShellCompletion --cmd codex \
       --bash <($out/bin/codex completion bash) \
       --fish <($out/bin/codex completion fish) \
       --zsh <($out/bin/codex completion zsh)
   '';
 
-  postFixup = ''
-    wrapProgram $out/bin/codex --prefix PATH : ${
-      lib.makeBinPath ([ ripgrep ] ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ])
-    }
-  '';
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
