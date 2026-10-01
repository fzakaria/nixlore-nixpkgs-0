From: "Meow" <github@xela.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pegasus-frontend: 0-unstable-2026-07-18 -> 0-unstable-2026-10-02
Date: Thu, 01 Oct 2026 23:24:13 +0000
Message-ID: <569225.patch.f3b6873d0493@nixpkgs.nixlore.dev>
In-Reply-To: <569225@nixpkgs.nixlore.dev>
References: <569225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569225/commits/f3b6873d04932fd13bce15c93cb00df3700661fb
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pegasus-frontend/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/pegasus-frontend/package.nix b/pkgs/by-name/pe/pegasus-frontend/package.nix
index 5607813dd5a5..c07f4d5deadf 100644
--- a/pkgs/by-name/pe/pegasus-frontend/package.nix
+++ b/pkgs/by-name/pe/pegasus-frontend/package.nix
@@ -6,18 +6,19 @@
   SDL2,
   sqlite,
   libsForQt5,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
   pname = "pegasus-frontend";
-  version = "0-unstable-2026-07-18";
+  version = "0-unstable-2026-10-02";
 
   src = fetchFromGitHub {
     owner = "mmatyas";
     repo = "pegasus-frontend";
-    rev = "6b322063a036db60cba5810fda82a3ce38f1e62f";
+    rev = "5d58223e58f84afb31d5d14a67438841b981a6fa";
     fetchSubmodules = true;
-    hash = "sha256-HsOli+iU9DjTrFSjBENiIURCXQcazB9QWrti7VszNvE=";
+    hash = "sha256-KfwDt8XhMRF+rnoVClHBIIXE7qG4+ItumlAI73poHLo=";
   };
 
   nativeBuildInputs = [
@@ -33,12 +34,17 @@ stdenv.mkDerivation {
       qtsvg
       qtgraphicaleffects
       qtx11extras
+      qtimageformats # required for additional image formats like webp
     ])
     ++ [
       sqlite
       SDL2
     ];
 
+  passthru.updateScript = unstableGitUpdater { };
+  __structuredAttrs = true;
+  strictDeps = true;
+
   meta = {
     description = "Cross platform, customizable graphical frontend for launching emulators and managing your game collection";
     mainProgram = "pegasus-fe";
