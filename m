From: "Rasheeq Azad" <rasheeqhere@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedrive: 2.5.6 -> 2.5.7
Date: Mon, 29 Sep 2025 19:07:51 +0000
Message-ID: <447271.patch.480efb1cbca8@nixpkgs.nixlore.dev>
In-Reply-To: <447271@nixpkgs.nixlore.dev>
References: <447271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447271/commits/480efb1cbca8fc8190b1db8ae9eaf7d003eb800b
X-GitHub-Login: howtonotwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also be more careful about quoting in postInstall.
---
 pkgs/by-name/on/onedrive/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
index 312f23b3eebe..5acae384102c 100644
--- a/pkgs/by-name/on/onedrive/package.nix
+++ b/pkgs/by-name/on/onedrive/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "onedrive";
-  version = "2.5.6";
+  version = "2.5.7";
 
   src = fetchFromGitHub {
     owner = "abraunegg";
     repo = "onedrive";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-AFaz1RkrtsdTZfaWobdcADbzsAhbdCzJPkQX6Pa7hN8=";
+    hash = "sha256-IllPh4YJvoAAyXDmSNwWDHN/EUtUuUqS7TOnBpr3Yts=";
   };
 
   outputs = [
@@ -53,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
   ]
   ++ lib.optionals withSystemd [ systemd ];
+  inherit coreutils;
 
   configureFlags = [
     (lib.enableFeature true "notifications")
@@ -68,9 +69,9 @@ stdenv.mkDerivation (finalAttrs: {
       --fish contrib/completions/complete.fish \
       --zsh contrib/completions/complete.zsh
 
-    for s in $out/lib/systemd/user/onedrive.service $out/lib/systemd/system/onedrive@.service; do
-      substituteInPlace $s \
-        --replace-fail "/usr/bin/sleep" "${coreutils}/bin/sleep"
+    for s in "$out/lib/systemd/"{user/onedrive,system/onedrive@}.service; do
+      substituteInPlace "$s" \
+        --replace-fail "/bin/sh -c 'sleep 15'" "''${coreutils@Q}/bin/sleep 15"
     done
   '';
 
