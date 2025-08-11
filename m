From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootc: don't build xtask
Date: Mon, 11 Aug 2025 14:28:33 +0000
Message-ID: <432826.patch.5aa1f4f4303e@nixpkgs.nixlore.dev>
In-Reply-To: <432826@nixpkgs.nixlore.dev>
References: <432826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432826/commits/5aa1f4f4303ee57d0066be68f5e57582b8ecf2b0
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bo/bootc/package.nix b/pkgs/by-name/bo/bootc/package.nix
index 29a547412368..b3e1ad6f1045 100644
--- a/pkgs/by-name/bo/bootc/package.nix
+++ b/pkgs/by-name/bo/bootc/package.nix
@@ -48,6 +48,8 @@ rustPlatform.buildRustPackage rec {
     "--skip=test_tar_write_tar_layer"
   ];
 
+  cargoBuildFlags = [ "-p bootc" ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
