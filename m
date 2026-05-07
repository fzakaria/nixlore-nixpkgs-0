From: "Willy Hille" <willy.hille@intenta.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aptly: stop shipping `files` binary
Date: Thu, 07 May 2026 10:49:59 +0000
Message-ID: <517629.patch.8275ce3cd016@nixpkgs.nixlore.dev>
In-Reply-To: <517629@nixpkgs.nixlore.dev>
References: <517629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517629/commits/8275ce3cd0166ed3c4d9cb7cd501d74a368b37ec
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `system` subpackage contains aptly system tests, including a "database corruption tool" in `system/files/corruptdb.go`,

this was previously installed as `$out/bin/files` along the mainProgram `aptly` and has no real world use outside of testing [citation needed]

remove to avoid oopsies and collisions
---
 pkgs/by-name/ap/aptly/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ap/aptly/package.nix b/pkgs/by-name/ap/aptly/package.nix
index 3028101b0b06..170332fc2c95 100644
--- a/pkgs/by-name/ap/aptly/package.nix
+++ b/pkgs/by-name/ap/aptly/package.nix
@@ -38,6 +38,9 @@ buildGoModule (finalAttrs: {
   preBuild = ''
     echo ${finalAttrs.version} > VERSION
   '';
+  excludedPackages = [
+    "system"
+  ];
 
   postInstall = ''
     installShellCompletion --bash --name aptly completion.d/aptly
