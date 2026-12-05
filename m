From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ivm: enable __structuredAttrs, modernize
Date: Sat, 05 Dec 2026 09:42:20 +0000
Message-ID: <597866.patch.8584040ab387@nixpkgs.nixlore.dev>
In-Reply-To: <597866@nixpkgs.nixlore.dev>
References: <597866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597866/commits/8584040ab387f9713c8da404a15ec7e65163c78a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 2a9dcad90af9ce463192d582b36e88a53f82b057)
---
 pkgs/by-name/iv/ivm/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/iv/ivm/package.nix b/pkgs/by-name/iv/ivm/package.nix
index 68410424e3ca..8efd68df9dfd 100644
--- a/pkgs/by-name/iv/ivm/package.nix
+++ b/pkgs/by-name/iv/ivm/package.nix
@@ -11,12 +11,15 @@
   libxml2,
   ncurses,
   nix-update-script,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ivm";
   version = "0.6.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "inko-lang";
     repo = "ivm";
@@ -53,11 +56,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
       }
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Cross-platform Inko version manager";
     homepage = "https://github.com/inko-lang/ivm";
+    changelog = "https://github.com/inko-lang/ivm/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mpl20;
     maintainers = [ lib.maintainers.feathecutie ];
     teams = [ lib.teams.ngi ];
