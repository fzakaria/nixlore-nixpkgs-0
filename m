From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] photoprism: drop unnecessary -Wno-return-local-addr CGO flag
Date: Fri, 30 Oct 2026 23:31:22 +0000
Message-ID: <581188.patch.904fe008822c@nixpkgs.nixlore.dev>
In-Reply-To: <581188@nixpkgs.nixlore.dev>
References: <581188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581188/commits/904fe008822cad70c9a2e8c1fe8fca715168503c
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue has long since been fixed upstream so this is no longer
necessary
---
 pkgs/by-name/ph/photoprism/backend.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ph/photoprism/backend.nix b/pkgs/by-name/ph/photoprism/backend.nix
index 7aa4853bb929..eee392e27e5e 100644
--- a/pkgs/by-name/ph/photoprism/backend.nix
+++ b/pkgs/by-name/ph/photoprism/backend.nix
@@ -53,8 +53,7 @@ buildGoModule {
 
   subPackages = [ "cmd/photoprism" ];
 
-  # https://github.com/mattn/go-sqlite3/issues/822
-  CGO_CFLAGS = "-Wno-return-local-addr -I${libtensorflow}/include";
+  CGO_CFLAGS = "-I${libtensorflow}/include";
 
   CGO_LDFLAGS = "-L${libtensorflow} -ltensorflow_framework";
 
