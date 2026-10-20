From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nextcloud-whiteboard-server: 1.3.0 -> 2.1.0
Date: Tue, 20 Oct 2026 21:09:19 +0000
Message-ID: <576552.patch.6adfb5da43b8@nixpkgs.nixlore.dev>
In-Reply-To: <576552@nixpkgs.nixlore.dev>
References: <576552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576552/commits/6adfb5da43b83dd353464e631cd05e2c006a5e11
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/nextcloud-whiteboard-server/package.nix      | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix b/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
index 311f0db26a6f..0a0af58b3822 100644
--- a/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
+++ b/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
@@ -5,20 +5,27 @@
   stdenv,
   makeWrapper,
   nodejs,
+  npm-lockfile-fix,
   nix-update-script,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "nextcloud-whiteboard-server";
-  version = "1.3.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "nextcloud";
     repo = "whiteboard";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fk+BiQ6jM/SvBioz56WHIhWGErgroCvagQq6/vMWCyk=";
+    postFetch = ''
+      # Requested upstream: https://github.com/nextcloud/whiteboard/pull/1421
+      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
+    '';
+    hash = "sha256-MlJHLiql2gGmUjNNPehkRTW4iQqTW5DL43+t1Wis6ys=";
   };
 
-  npmDepsHash = "sha256-x6ccAOq0yZ8DfZLIp2ZNpT8HMAjBr+e4gsEOUOskABs=";
+  npmDepsHash = "sha256-4zallneSkRAiJqyWhkkzHkQ55wi4Uf5RdHS8tc1KbLc=";
+
+  npmFlags = [ "--legacy-peer-deps" ];
 
   nativeBuildInputs = [ makeWrapper ];
 
