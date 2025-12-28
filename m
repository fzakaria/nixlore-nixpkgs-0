From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] age: use versionCheckHook
Date: Sun, 28 Dec 2025 14:45:10 +0000
Message-ID: <474814.patch.26606ab6ec8d@nixpkgs.nixlore.dev>
In-Reply-To: <474814@nixpkgs.nixlore.dev>
References: <474814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474814/commits/26606ab6ec8dfbe962db72da12b1642298fa7728
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 108bd7282b38a911fb42d92e7c00f3d8a3f32076)
---
 pkgs/by-name/ag/age/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ag/age/package.nix b/pkgs/by-name/ag/age/package.nix
index a7b64e71b598..1b7fb1058aa1 100644
--- a/pkgs/by-name/ag/age/package.nix
+++ b/pkgs/by-name/ag/age/package.nix
@@ -12,6 +12,7 @@
   age-plugin-1p,
   makeWrapper,
   runCommand,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -40,15 +41,9 @@ buildGoModule (final: {
     installManPage doc/*.1
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
   doInstallCheck = true;
-  installCheckPhase = ''
-    if [[ "$("$out/bin/${final.pname}" --version)" == "${final.version}" ]]; then
-      echo '${final.pname} smoke check passed'
-    else
-      echo '${final.pname} smoke check failed'
-      return 1
-    fi
-  '';
 
   # plugin test is flaky, see https://github.com/FiloSottile/age/issues/517
   checkFlags = [
