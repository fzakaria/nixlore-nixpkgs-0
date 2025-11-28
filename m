From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] podman-desktop: force disable electron-builder signing on arm64
Date: Fri, 28 Nov 2025 16:50:24 +0000
Message-ID: <465987.patch.6080335bb1da@nixpkgs.nixlore.dev>
In-Reply-To: <465987@nixpkgs.nixlore.dev>
References: <465987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465987/commits/6080335bb1da239b8a1352a7e6e5fd1cced5c43f
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with CSC_IDENTITY_AUTO_DISCOVERY=false, latest builder attempts to
sign if on arm64 unless identity is forcefully set to `null`.

The problem that builder tries to solve with falling back to an ad-hoc
signature doesn't affect us because we later sign binaries with our own
hook. So it should be safe to disable builder's signature logic.

(cherry picked from commit a1fcfb6d83b30d987bd727013def82cdf9f27976)
---
 pkgs/by-name/po/podman-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index 6a7fdab741ed..72d53b687db5 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -71,10 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
-  # Don't attempt to sign the darwin app bundle.
-  # It's impure and may fail in some restricted environments.
-  CSC_IDENTITY_AUTO_DISCOVERY = lib.optionals stdenv.hostPlatform.isDarwin "false";
-
   nativeBuildInputs = [
     nodejs
     pnpm_10.configHook
@@ -94,9 +90,13 @@ stdenv.mkDerivation (finalAttrs: {
     chmod -R u+w electron-dist
 
     pnpm build
+
+    # Explicitly set identity to null to avoid signing on arm64 macs with newer electron-builder.
+    # See: https://github.com/electron-userland/electron-builder/pull/9007
     ./node_modules/.bin/electron-builder \
       --dir \
       --config .electron-builder.config.cjs \
+      -c.mac.identity=null \
       -c.electronDist=electron-dist \
       -c.electronVersion=${electron.version}
 
