From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud-whiteboard-server: 2.1.0 -> 2.1.2
Date: Thu, 22 Oct 2026 16:01:28 +0000
Message-ID: <577435.patch.34a9af958e78@nixpkgs.nixlore.dev>
In-Reply-To: <577435@nixpkgs.nixlore.dev>
References: <577435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577435/commits/34a9af958e787b0fb5e359393ab3a8db579f9346
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/nextcloud-whiteboard-server/package.nix      | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix b/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
index 8a523e41f612..22000abc525f 100644
--- a/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
+++ b/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
@@ -4,26 +4,21 @@
   fetchFromGitHub,
   makeWrapper,
   nodejs,
-  npm-lockfile-fix,
   nix-update-script,
   fetchNextcloudApp,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "nextcloud-whiteboard-server";
-  version = "2.1.0";
+  version = "2.1.2";
 
   src = fetchFromGitHub {
     owner = "nextcloud";
     repo = "whiteboard";
     tag = "v${finalAttrs.version}";
-    postFetch = ''
-      # Requested upstream: https://github.com/nextcloud/whiteboard/pull/1421
-      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
-    '';
-    hash = "sha256-MlJHLiql2gGmUjNNPehkRTW4iQqTW5DL43+t1Wis6ys=";
+    hash = "sha256-xL2ZCG10/73DAkOgvPrssm7Mty5aJ1juVkcLle/g4oI=";
   };
 
-  npmDepsHash = "sha256-4zallneSkRAiJqyWhkkzHkQ55wi4Uf5RdHS8tc1KbLc=";
+  npmDepsHash = "sha256-JVdoHbkF+l+Ed8t6kuEk5UCIUMO16yGjmuG6eWCZwww=";
 
   npmFlags = [ "--legacy-peer-deps" ];
 
@@ -37,7 +32,7 @@ buildNpmPackage (finalAttrs: {
   passthru.app = fetchNextcloudApp {
     appName = "whiteboard";
     appVersion = finalAttrs.version;
-    hash = "sha256-4JWPiSvy8Xmv7mhepHD4EwzgoAk6kiIaiLpKntLSheM=";
+    hash = "sha256-uj29Wz8aDTSvNoMFrHf9oGMwdFe4vRQ5Vcw1k9DO7r0=";
     license = "agpl3Plus";
     homepage = "https://github.com/nextcloud/whiteboard";
     url = "https://github.com/nextcloud-releases/whiteboard/releases/download/v${finalAttrs.version}/whiteboard-v${finalAttrs.version}.tar.gz";
