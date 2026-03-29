From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] wasmer-pack: 0.7.1 -> 0.7.2
Date: Sun, 29 Mar 2026 13:04:11 +0000
Message-ID: <504682.patch.b335d669cdeb@nixpkgs.nixlore.dev>
In-Reply-To: <504682@nixpkgs.nixlore.dev>
References: <504682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504682/commits/b335d669cdeb62696518d342237da285814431ea
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmer-pack/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/wasmer-pack/package.nix b/pkgs/by-name/wa/wasmer-pack/package.nix
index ff17e0f5fe17..16e38c24b8c0 100644
--- a/pkgs/by-name/wa/wasmer-pack/package.nix
+++ b/pkgs/by-name/wa/wasmer-pack/package.nix
@@ -2,31 +2,38 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wasmer-pack";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "wasmerio";
     repo = "wasmer-pack";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+wqgYkdkuhPFkJBdQLnUKAGmUfGBU9mBfMRNBFmiT4E=";
+    hash = "sha256-9dIdwDKQyut2n1hgq4QzNZuGmGb1wUSmTJf9no6XI5A=";
   };
 
-  cargoHash = "sha256-PZudXmdPz6fG7NDC/yN7qG+RQFSzNynXo6SpYJEku9A=";
+  cargoHash = "sha256-Hz+cvi82K9NJrn2yEkrVa29yhDUiE1gXZOwHFPljqqw=";
 
   cargoBuildFlags = [ "-p=wasmer-pack-cli" ];
 
   # requires internet access
   doCheck = false;
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Import your WebAssembly code just like any other dependency";
     mainProgram = "wasmer-pack";
     homepage = "https://github.com/wasmerio/wasmer-pack";
-    changelog = "https://github.com/wasmerio/wasmer-pack/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/wasmerio/wasmer-pack/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.progrm_jarvis ];
   };
