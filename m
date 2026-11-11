From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] uutils-findutils: cleanup
Date: Wed, 11 Nov 2026 21:45:40 +0000
Message-ID: <586920.patch.c030ce876f81@nixpkgs.nixlore.dev>
In-Reply-To: <586920@nixpkgs.nixlore.dev>
References: <586920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586920/commits/c030ce876f8171cc16c6c61eb44788ef815227f8
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-findutils/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-findutils/package.nix b/pkgs/by-name/uu/uutils-findutils/package.nix
index 805c549c51e9..ed5dd85b352b 100644
--- a/pkgs/by-name/uu/uutils-findutils/package.nix
+++ b/pkgs/by-name/uu/uutils-findutils/package.nix
@@ -43,15 +43,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgram = "${placeholder "out"}/bin/find";
   doInstallCheck = true;
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/uutils/findutils/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/uutils/findutils/releases/tag/${finalAttrs.src.tag}";
     description = "Rust implementation of findutils";
     homepage = "https://github.com/uutils/findutils";
     license = lib.licenses.mit;
