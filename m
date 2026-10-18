From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3code: use stable Electron app name
Date: Sun, 18 Oct 2026 17:56:42 +0000
Message-ID: <575686.patch.53feaacf4b24@nixpkgs.nixlore.dev>
In-Reply-To: <575686@nixpkgs.nixlore.dev>
References: <575686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575686/commits/53feaacf4b245d152edd971f3a05a2ec6d2d708d
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron takes the app name from package.json `productName`, which is
also the safeStorage keyring/Keychain identity, so the upstream Alpha ->
Beta rename broke decryption of existing secrets. Install package.json
with `name: "t3code"` and no `productName`, like the official builds.

Assisted-by: Cursor (Claude Fable 5.1)
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 9eda7a3fe6e1..c54f40454601 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -4,6 +4,7 @@
   electron_44,
   fetchFromGitHub,
   installShellFiles,
+  jq,
   lib,
   libicns,
   libsecret,
@@ -28,7 +29,7 @@
 stdenv.mkDerivation (
   finalAttrs:
   let
-    appName = "T3 Code (Alpha)";
+    appName = "T3 Code (Beta)";
     electron = electron_44;
     pnpm = pnpm_11;
     desktopIcon =
@@ -63,6 +64,7 @@ stdenv.mkDerivation (
 
     nativeBuildInputs = [
       installShellFiles
+      jq
       makeBinaryWrapper
       node-gyp
       nodejs
@@ -145,9 +147,15 @@ stdenv.mkDerivation (
       cp --recursive --no-preserve=mode node_modules "$out"/libexec/t3code
       cp --recursive --no-preserve=mode apps/server/{node_modules,dist} "$out"/libexec/t3code/apps/server
       cp --recursive --no-preserve=mode \
-        apps/desktop/{package.json,node_modules,dist-electron} \
+        apps/desktop/{node_modules,dist-electron} \
         "$out"/libexec/t3code/apps/desktop
 
+      # Electron derives the app name, and with it the safeStorage keyring /
+      # Keychain identity, from `productName` or `name`. Use `t3code` like the
+      # official builds so encrypted data stays readable across rebrands.
+      jq '.name = "t3code" | del(.productName)' apps/desktop/package.json \
+        > "$out"/libexec/t3code/apps/desktop/package.json
+
       mkdir --parents "$out"/libexec/t3code/apps/desktop/prod-resources
       install --mode=444 ${desktopIcon} \
         "$out"/libexec/t3code/apps/desktop/prod-resources/icon.png
