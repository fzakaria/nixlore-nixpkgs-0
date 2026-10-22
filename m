From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taze: prune deps before installation
Date: Thu, 22 Oct 2026 01:56:33 +0000
Message-ID: <577154.patch.d37c26202192@nixpkgs.nixlore.dev>
In-Reply-To: <577154@nixpkgs.nixlore.dev>
References: <577154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577154/commits/d37c26202192d5dc695db64c0afce14b97d40bc5
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~180mb on installation
---
 pkgs/by-name/ta/taze/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ta/taze/package.nix b/pkgs/by-name/ta/taze/package.nix
index ca249412e1e9..0c5c83c72fb4 100644
--- a/pkgs/by-name/ta/taze/package.nix
+++ b/pkgs/by-name/ta/taze/package.nix
@@ -44,6 +44,14 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  preInstall = ''
+    # Prune deps before installing to save space
+    CI=true pnpm prune --prod --ignore-scripts
+    # Clean up broken symlinks left behind by `pnpm prune`
+    # https://github.com/pnpm/pnpm/issues/3645
+    find node_modules -xtype l -delete
+  '';
+
   dontNpmPrune = true;
 
   nativeInstallCheckInputs = [
