From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin-desktop: use structuredAttrs instead of passAsFile
Date: Mon, 09 Mar 2026 15:14:24 +0000
Message-ID: <498261.patch.badb2f1ad04e@nixpkgs.nixlore.dev>
In-Reply-To: <498261@nixpkgs.nixlore.dev>
References: <498261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498261/commits/badb2f1ad04ee4ac9430e3a1872626adb16ffdb6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atuin-desktop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
index 2e3de7995a0b..411a27bbd67f 100644
--- a/pkgs/by-name/at/atuin-desktop/package.nix
+++ b/pkgs/by-name/at/atuin-desktop/package.nix
@@ -125,8 +125,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # Otherwise tauri will look for a private key we don't have.
   tauriConf = builtins.toJSON { bundle.createUpdaterArtifacts = false; };
-  passAsFile = [ "tauriConf" ];
   preBuild = ''
+    tauriConfPath="tauriConf"
+    printf "%s" "$tauriConf" > "$tauriConfPath"
     tauriBuildFlags+=(
       "--config"
       "$tauriConfPath"
@@ -164,6 +165,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   doCheck = !stdenv.isDarwin;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Local-first, executable runbook editor";
     homepage = "https://atuin.sh";
