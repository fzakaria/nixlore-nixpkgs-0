From: "Nikita Denissov" <n.denissov@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-authenticator: fix crash on Wayland
Date: Thu, 27 Aug 2026 06:28:49 +0000
Message-ID: <556931.patch.fdb7bbd4a0a0@nixpkgs.nixlore.dev>
In-Reply-To: <556931@nixpkgs.nixlore.dev>
References: <556931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556931/commits/fdb7bbd4a0a00769dce53af247c21c03e299634d
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Set `WEBKIT_DISABLE_COMPOSITING_MODE=1` to prevent WebKitGTK from crashing on Wayland (`Error 71` and `Failed to create GBM buffer`).
- Migrate from manual `wrapProgram` to `gappsWrapperArgs` in `preFixup` to avoid double-wrapping, as `wrapGAppsHook4` is already used in `nativeBuildInputs`.

Closes #501569

(cherry picked from commit 3ab17788bb26ffb4f4593071628fd2887cab78b6)
---
 pkgs/by-name/pr/proton-authenticator/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-authenticator/package.nix b/pkgs/by-name/pr/proton-authenticator/package.nix
index 55d5b45ec707..2dfa53477a9a 100644
--- a/pkgs/by-name/pr/proton-authenticator/package.nix
+++ b/pkgs/by-name/pr/proton-authenticator/package.nix
@@ -37,12 +37,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -Dm755 usr/bin/proton-authenticator $out/bin/${finalAttrs.meta.mainProgram}
     cp -r usr/share $out
 
-    wrapProgram "$out/bin/${finalAttrs.meta.mainProgram}" \
-      --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules"
-
     runHook postInstall
   '';
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules"
+      --set WEBKIT_DISABLE_COMPOSITING_MODE 1
+    )
+  '';
+
   meta = {
     description = "Two-factor authentication manager with optional sync";
     homepage = "https://proton.me/authenticator";
