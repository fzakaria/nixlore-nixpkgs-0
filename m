From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <niklas@benaco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] moonfire-nvr.ui: Fix UI not being built at all
Date: Thu, 15 Oct 2026 23:04:38 +0000
Message-ID: <574636.patch.c36bd3e4e78f@nixpkgs.nixlore.dev>
In-Reply-To: <574636@nixpkgs.nixlore.dev>
References: <574636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574636/commits/c36bd3e4e78f2cdc2dc48521306d5b94d56d83ea
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `public` dir copied so far only contained Vite's static files,
not the actual build output files built by it.

Assisted-by: Claude Opus 5.5 in Zoo Code, human review
---
 pkgs/by-name/mo/moonfire-nvr/ui.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moonfire-nvr/ui.nix b/pkgs/by-name/mo/moonfire-nvr/ui.nix
index b66bbf87a45a..e60a6fde6f1d 100644
--- a/pkgs/by-name/mo/moonfire-nvr/ui.nix
+++ b/pkgs/by-name/mo/moonfire-nvr/ui.nix
@@ -27,10 +27,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-U/SHOVlx0kj1hfl09KcPg3CQZX9HZE5SghVEThWL1RA=";
   };
 
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run build
+
+    runHook postBuild
+  '';
+
   installPhase = ''
     runHook preInstall
 
-    cp -r public $out
+    cp -r dist $out
 
     runHook postInstall
   '';
