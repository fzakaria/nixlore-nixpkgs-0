From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vikunja.veans: add completions and enable darwin
Date: Mon, 17 Aug 2026 16:20:17 +0000
Message-ID: <553669.patch.fbfed9493c60@nixpkgs.nixlore.dev>
In-Reply-To: <553669@nixpkgs.nixlore.dev>
References: <553669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553669/commits/fbfed9493c60f5ab8952749edc526a0d10498ab9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vikunja/veans.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/vi/vikunja/veans.nix b/pkgs/by-name/vi/vikunja/veans.nix
index a5092462871c..ed1bc60c667f 100644
--- a/pkgs/by-name/vi/vikunja/veans.nix
+++ b/pkgs/by-name/vi/vikunja/veans.nix
@@ -3,7 +3,10 @@
   src,
   version,
 
+  lib,
   buildGoModule,
+  installShellFiles,
+  stdenv,
 }:
 
 buildGoModule (finalAttrs: {
@@ -23,6 +26,17 @@ buildGoModule (finalAttrs: {
     "-X main.version=v${finalAttrs.version}"
   ];
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd veans \
+      --bash <($out/bin/veans completion bash) \
+      --zsh <($out/bin/veans completion zsh) \
+      --fish <($out/bin/veans completion fish)
+  '';
+
   # needs a running vikunja instance
   doCheck = false;
 
@@ -30,5 +44,6 @@ buildGoModule (finalAttrs: {
     description = "A beans-shaped CLI for Vikunja";
     homepage = "https://vikunja.io/docs/veans/";
     mainProgram = "veans";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
