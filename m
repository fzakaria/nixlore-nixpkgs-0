From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcporter: prune deps before installing
Date: Wed, 21 Oct 2026 04:20:20 +0000
Message-ID: <576675.patch.77fbba97e84d@nixpkgs.nixlore.dev>
In-Reply-To: <576675@nixpkgs.nixlore.dev>
References: <576675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576675/commits/77fbba97e84de84d010a8d01eb92c58ecc9c4895
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~200mb of install size
---
 pkgs/by-name/mc/mcporter/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mc/mcporter/package.nix b/pkgs/by-name/mc/mcporter/package.nix
index 43517061b51e..2b541a8d92a4 100644
--- a/pkgs/by-name/mc/mcporter/package.nix
+++ b/pkgs/by-name/mc/mcporter/package.nix
@@ -46,6 +46,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  preInstall = ''
+    CI=true pnpm prune --prod --ignore-scripts
+    # Clean up broken symlinks left behind by `pnpm prune`
+    # https://github.com/pnpm/pnpm/issues/3645
+    find node_modules -xtype l -delete
+  '';
+
   dontNpmPrune = true;
 
   nativeInstallCheckInputs = [
