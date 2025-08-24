From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] equibop: remove broken withSystemEquicord argument
Date: Sun, 24 Aug 2025 07:46:16 +0000
Message-ID: <436396.patch.e4e6cc242db3@nixpkgs.nixlore.dev>
In-Reply-To: <436396@nixpkgs.nixlore.dev>
References: <436396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436396/commits/e4e6cc242db3ace23cae472ba60f53a817378e9c
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eq/equibop/package.nix             | 10 +---------
 .../eq/equibop/use_system_equicord.patch        | 17 -----------------
 2 files changed, 1 insertion(+), 26 deletions(-)
 delete mode 100644 pkgs/by-name/eq/equibop/use_system_equicord.patch

diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
index d0bf4846a87e..0a083416cbea 100644
--- a/pkgs/by-name/eq/equibop/package.nix
+++ b/pkgs/by-name/eq/equibop/package.nix
@@ -17,9 +17,6 @@
   nix-update-script,
   withTTS ? true,
   withMiddleClickScroll ? false,
-  # Enables the use of Equicord from nixpkgs instead of
-  # letting Equibop manage it's own version
-  withSystemEquicord ? false,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "equibop";
@@ -65,12 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./disable_update_checking.patch
-  ]
-  ++ lib.optional withSystemEquicord (
-    replaceVars ./use_system_equicord.patch {
-      inherit equicord;
-    }
-  );
+  ];
 
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
diff --git a/pkgs/by-name/eq/equibop/use_system_equicord.patch b/pkgs/by-name/eq/equibop/use_system_equicord.patch
deleted file mode 100644
index 3401e10ba331..000000000000
--- a/pkgs/by-name/eq/equibop/use_system_equicord.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git i/src/main/constants.ts w/src/main/constants.ts
-index afb171f..c6a014e 100644
---- i/src/main/constants.ts
-+++ w/src/main/constants.ts
-@@ -30,10 +30,7 @@ export const VENCORD_THEMES_DIR = join(DATA_DIR, "themes");
- 
- // needs to be inline require because of circular dependency
- // as otherwise "DATA_DIR" (which is used by ./settings) will be uninitialised
--export const VENCORD_DIR = (() => {
--    const { State } = require("./settings") as typeof import("./settings");
--    return State.store.equicordDir ? join(State.store.equicordDir, "equibop") : join(SESSION_DATA_DIR, "equicord.asar");
--})();
-+export const VENCORD_DIR = "@equicord@";
- 
- export const USER_AGENT = `Equibop/${app.getVersion()} (https://github.com/Equicord/Equibop)`;
- 
-
