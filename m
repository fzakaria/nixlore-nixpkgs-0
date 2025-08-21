From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symfony-cli: add completions and adopt
Date: Thu, 21 Aug 2025 11:30:07 +0000
Message-ID: <435549.patch.c4c331190679@nixpkgs.nixlore.dev>
In-Reply-To: <435549@nixpkgs.nixlore.dev>
References: <435549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435549/commits/c4c33119067979895c9ce484dfe445d1a31aa1df
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/symfony-cli/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/symfony-cli/package.nix b/pkgs/by-name/sy/symfony-cli/package.nix
index a50c69b2234f..5ba29eeccb4a 100644
--- a/pkgs/by-name/sy/symfony-cli/package.nix
+++ b/pkgs/by-name/sy/symfony-cli/package.nix
@@ -7,6 +7,7 @@
   symfony-cli,
   nssTools,
   makeBinaryWrapper,
+  installShellFiles,
 }:
 
 buildGoModule (finalAttrs: {
@@ -39,15 +40,22 @@ buildGoModule (finalAttrs: {
 
   buildInputs = [ makeBinaryWrapper ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
   postInstall = ''
     mkdir $out/libexec
     mv $out/bin/symfony-cli $out/libexec/symfony
 
     makeBinaryWrapper $out/libexec/symfony $out/bin/symfony \
       --prefix PATH : ${lib.makeBinPath [ nssTools ]}
+
+    installShellCompletion --cmd symfony \
+      --bash <($out/bin/symfony completion bash) \
+      --fish <($out/bin/symfony completion fish) \
+      --zsh <($out/bin/symfony completion zsh)
   '';
 
-  # Tests requires network access
+  # Tests require network access
   doCheck = false;
 
   passthru = {
@@ -65,6 +73,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/symfony-cli/symfony-cli";
     license = lib.licenses.agpl3Plus;
     mainProgram = "symfony";
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ patka ];
   };
 })
