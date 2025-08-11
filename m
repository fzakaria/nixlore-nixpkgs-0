From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] air-formatter: don't build xtask
Date: Mon, 11 Aug 2025 14:26:35 +0000
Message-ID: <432825.patch.d0d2f76c542b@nixpkgs.nixlore.dev>
In-Reply-To: <432825@nixpkgs.nixlore.dev>
References: <432825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432825/commits/d0d2f76c542bff660ac24bb853389f5b5eafc6e4
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/air-formatter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ai/air-formatter/package.nix b/pkgs/by-name/ai/air-formatter/package.nix
index 70f1b416c1e7..4d8bc5240a7e 100644
--- a/pkgs/by-name/ai/air-formatter/package.nix
+++ b/pkgs/by-name/ai/air-formatter/package.nix
@@ -27,6 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
+  cargoBuildFlags = [ "-p air" ];
+
   passthru = {
     updateScript = nix-update-script { };
   };
