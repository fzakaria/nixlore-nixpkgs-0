From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greed: 4.5 -> 5.2
Date: Fri, 02 Oct 2026 22:58:39 +0000
Message-ID: <569610.patch.5a3513697a8e@nixpkgs.nixlore.dev>
In-Reply-To: <569610@nixpkgs.nixlore.dev>
References: <569610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569610/commits/5a3513697a8eea35924ee06d28a4956857d5ec3c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greed/package.nix | 24 ++++++------------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/gr/greed/package.nix b/pkgs/by-name/gr/greed/package.nix
index 43a21e05a0ed..a1b8083a06b3 100644
--- a/pkgs/by-name/gr/greed/package.nix
+++ b/pkgs/by-name/gr/greed/package.nix
@@ -1,40 +1,28 @@
 {
   lib,
-  stdenv,
   fetchFromGitLab,
-  ncurses,
-  asciidoctor,
   gitUpdater,
+  rustPlatform,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "greed";
-  version = "4.5";
+  version = "5.2";
 
   src = fetchFromGitLab {
     owner = "esr";
     repo = "greed";
     tag = finalAttrs.version;
-    hash = "sha256-S2K6nn4WS1gOvhlYK/UH1hfA0pzij4w5SeP004WVZik=";
+    hash = "sha256-zhbx+4ZtsIAVfQ99FndLwGWnqf4QeZHDBUynBDFVssM=";
   };
 
+  cargoHash = "sha256-AT7o6uMdV6NtsbZwjh/r9OUMH7glaOeFfMvMJxVwXtA=";
+
   postPatch = ''
     substituteInPlace Makefile \
-      --replace-fail "-lcurses" "-lncurses" \
       --replace-fail "/usr/games/lib/greed.hs" "/var/lib/greed/greed.hs"
   '';
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  buildInputs = [
-    ncurses
-  ];
-
-  nativeBuildInputs = [
-    asciidoctor
-  ];
-
   passthru = {
     updateScript = gitUpdater { };
   };
