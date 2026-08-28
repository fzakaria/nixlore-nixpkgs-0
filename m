From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/82] urweb: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:10 +0000
Message-ID: <557451.patch.f6b4893f1618@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/f6b4893f16188cddc0d04225ef903c86d47e9d0a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://hydra.nixos.org/build/344214226
---
 pkgs/by-name/ur/urweb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ur/urweb/package.nix b/pkgs/by-name/ur/urweb/package.nix
index 445c01cec8f0..e79a09bfda7a 100644
--- a/pkgs/by-name/ur/urweb/package.nix
+++ b/pkgs/by-name/ur/urweb/package.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation rec {
   env.NIX_CFLAGS_COMPILE = toString [
     # Needed with GCC 12
     "-Wno-error=use-after-free"
+    "-Wno-error=discarded-qualifiers"
   ];
 
   # Be sure to keep the statically linked libraries
