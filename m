From: "Jade Lynn Masker" <donottellmetonottellyou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] legendsviewer-next: unpin node
Date: Sun, 01 Nov 2026 20:27:43 +0000
Message-ID: <581919.patch.82205c987cde@nixpkgs.nixlore.dev>
In-Reply-To: <581919@nixpkgs.nixlore.dev>
References: <581919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581919/commits/82205c987cde9f5d64f9d41519f68390f204dc9a
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Node 22 will be removed soon as it will go end-of-life release 26.11.
Doesn't seem to be a reason to pin it anyway.
---
 pkgs/by-name/le/legendsviewer-next/frontend.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/legendsviewer-next/frontend.nix b/pkgs/by-name/le/legendsviewer-next/frontend.nix
index 34aa35831fbd..a360cfbe3d41 100644
--- a/pkgs/by-name/le/legendsviewer-next/frontend.nix
+++ b/pkgs/by-name/le/legendsviewer-next/frontend.nix
@@ -4,16 +4,20 @@
   patches,
 
   lib,
-  nodejs_22,
+  nodejs,
 
   buildNpmPackage,
 }:
 buildNpmPackage {
   pname = "legends-viewer-frontend";
 
-  inherit version src patches;
+  inherit
+    version
+    src
+    patches
+    nodejs
+    ;
 
-  nodejs = nodejs_22;
   npmDepsHash = "sha256-Hlo+G/d0glDutBwQU1Y5rfLD7IcfWtAClJPyrX5QBQg=";
 
   postPatch = ''
