From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python-launcher: adopt
Date: Thu, 15 Oct 2026 12:53:29 +0000
Message-ID: <574445.patch.86c2a8f64552@nixpkgs.nixlore.dev>
In-Reply-To: <574445@nixpkgs.nixlore.dev>
References: <574445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574445/commits/86c2a8f64552d80e0e074622c8b025426a2e1cb8
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adopt the package as part of #458096. Add novalkun to maintainers and wire up nix-update-script. versionCheckHook is intentionally not added: the py launcher forwards --version to the selected Python interpreter.

Assisted-by: opencode (deepseek-flash)
(cherry picked from commit 4751a6f0f968d633effcdbc14ecbcbb88f4f7d91)
---
 pkgs/by-name/py/python-launcher/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/python-launcher/package.nix b/pkgs/by-name/py/python-launcher/package.nix
index 8b82ae0108ad..d2bb7ad30d5a 100644
--- a/pkgs/by-name/py/python-launcher/package.nix
+++ b/pkgs/by-name/py/python-launcher/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   python3,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,12 +23,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   useNextest = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Implementation of the `py` command for Unix-based platforms";
     homepage = "https://github.com/brettcannon/python-launcher";
     changelog = "https://github.com/brettcannon/python-launcher/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ novalkun ];
     mainProgram = "py";
   };
 })
