From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json-tui: Fix linux build
Date: Sun, 26 Jul 2026 12:59:46 +0000
Message-ID: <545944.patch.eb2f61377317@nixpkgs.nixlore.dev>
In-Reply-To: <545944@nixpkgs.nixlore.dev>
References: <545944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545944/commits/eb2f613773179ab59b39a1ba480303a51dbdcce0
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-tui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/js/json-tui/package.nix b/pkgs/by-name/js/json-tui/package.nix
index 6dcac51bbb47..05cc08c6f76c 100644
--- a/pkgs/by-name/js/json-tui/package.nix
+++ b/pkgs/by-name/js/json-tui/package.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
+  env.NIX_CFLAGS_COMPILE = "-fexceptions";
+
   cmakeFlags = [
     "-Wno-dev" # suppress cmake warning about deprecated usage
     (lib.cmakeBool "JSON_TUI_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
