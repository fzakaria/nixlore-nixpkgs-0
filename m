From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hicolor-icon-theme: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 07:14:46 +0000
Message-ID: <595431.patch.68f4eea72409@nixpkgs.nixlore.dev>
In-Reply-To: <595431@nixpkgs.nixlore.dev>
References: <595431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595431/commits/68f4eea7240992d4a4c0dd368e00b4639fec2c34
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/hi/hicolor-icon-theme/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hicolor-icon-theme/package.nix b/pkgs/by-name/hi/hicolor-icon-theme/package.nix
index 77e81a6c1ae5..786102835395 100644
--- a/pkgs/by-name/hi/hicolor-icon-theme/package.nix
+++ b/pkgs/by-name/hi/hicolor-icon-theme/package.nix
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     domain = "gitlab.freedesktop.org";
     owner = "xdg";
     repo = "default-icon-theme";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-uoB7u/ok7vMxKDl8pINdnV9VsvmsntBcZuz3Q4zGz7M=";
   };
 
@@ -33,12 +33,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   setupHook = ./setup-hook.sh;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
   meta = {
     description = "Default fallback theme used by implementations of the icon theme specification";
     homepage = "https://www.freedesktop.org/wiki/Software/icon-theme/";
-    changelog = "https://gitlab.freedesktop.org/xdg/default-icon-theme/-/blob/${finalAttrs.src.rev}/NEWS";
+    changelog = "https://gitlab.freedesktop.org/xdg/default-icon-theme/-/blob/${finalAttrs.src.tag}/NEWS";
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl2Only;
     pkgConfigModules = [ "default-icon-theme" ];
