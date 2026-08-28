From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/82] livegrep: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:36 +0000
Message-ID: <557451.patch.f2926847c4af@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/f2926847c4af5b0ccab1665971717bdd9e31f48c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344166092
---
 pkgs/by-name/li/livegrep/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/livegrep/package.nix b/pkgs/by-name/li/livegrep/package.nix
index f2b8d4a47463..3fc784850bae 100644
--- a/pkgs/by-name/li/livegrep/package.nix
+++ b/pkgs/by-name/li/livegrep/package.nix
@@ -94,7 +94,10 @@ buildBazelPackage {
     "file://${registry}"
   ];
 
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+  env = {
+    NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
     LIBTOOL = "${cctools}/bin/libtool";
   };
 
