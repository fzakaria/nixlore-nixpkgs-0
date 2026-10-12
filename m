From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nono: install shell completions
Date: Mon, 12 Oct 2026 15:09:56 +0000
Message-ID: <573242.patch.4a69032b6c6b@nixpkgs.nixlore.dev>
In-Reply-To: <573242@nixpkgs.nixlore.dev>
References: <573242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573242/commits/4a69032b6c6bfb91e49b7a06d5abec01d4c4593f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nono/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
index 2bdcfa21cf3c..860305207f00 100644
--- a/pkgs/by-name/no/nono/package.nix
+++ b/pkgs/by-name/no/nono/package.nix
@@ -8,6 +8,7 @@
 
   dbus,
 
+  installShellFiles,
   writableTmpDirAsHomeHook,
   gitMinimal,
   nix-update-script,
@@ -29,6 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    installShellFiles
   ];
 
   buildInputs = [
@@ -227,6 +229,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ]
   );
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd nono \
+      --bash <($out/bin/nono completion bash) \
+      --zsh <($out/bin/nono completion zsh) \
+      --fish <($out/bin/nono completion fish)
+  '';
+
   passthru.updateScript = nix-update-script { };
   meta = {
     description = "Secure, kernel-enforced sandbox for AI agents, MCP and LLM workloads";
