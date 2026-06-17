From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tuxedo: fix builds on Darwin
Date: Wed, 17 Jun 2026 18:52:34 +0000
Message-ID: <532749.patch.a77fa848833a@nixpkgs.nixlore.dev>
In-Reply-To: <532749@nixpkgs.nixlore.dev>
References: <532749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532749/commits/a77fa848833a755fcee8c66c1b02fd07d70d07d7
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxedo/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tuxedo/package.nix b/pkgs/by-name/tu/tuxedo/package.nix
index 7872da38b27e..a98a359fb42e 100644
--- a/pkgs/by-name/tu/tuxedo/package.nix
+++ b/pkgs/by-name/tu/tuxedo/package.nix
@@ -23,16 +23,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
-  passthru.updateScript = nix-update-script { };
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  __darwinAllowLocalNetworking = true;
+
   checkFlags = [
     # Failure
     "--skip=insert_dialog_after_nl_parse"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "fast, keyboard-driven terminal UI for todo.txt";
     homepage = "https://github.com/webstonehq/tuxedo";
