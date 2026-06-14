From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rs-reticulum: remote `meta.mainProgram`, fix `versionCheckHook`
Date: Sun, 14 Jun 2026 09:00:27 +0000
Message-ID: <531594.patch.081d077cc537@nixpkgs.nixlore.dev>
In-Reply-To: <531594@nixpkgs.nixlore.dev>
References: <531594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531594/commits/081d077cc53722a444f005cc595e7f8472059bd7
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rs-reticulum/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rs/rs-reticulum/package.nix b/pkgs/by-name/rs/rs-reticulum/package.nix
index 2f8a2867fc6d..4b2b4f81fc4e 100644
--- a/pkgs/by-name/rs/rs-reticulum/package.nix
+++ b/pkgs/by-name/rs/rs-reticulum/package.nix
@@ -47,6 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/rnid-rs";
 
   passthru.updateScript = nix-update-script { };
 
@@ -56,6 +57,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/ratspeak/rsReticulum";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ drupol ];
-    mainProgram = "rs-reticulum";
   };
 })
