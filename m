From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catatonit: fix cross install check
Date: Fri, 02 Oct 2026 05:49:38 +0000
Message-ID: <569308.patch.383132fad3fd@nixpkgs.nixlore.dev>
In-Reply-To: <569308@nixpkgs.nixlore.dev>
References: <569308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569308/commits/383132fad3fd31986f52fcc1bc09e5baa017a7c7
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the target-prefixed readelf from stdenv so the static linkage check
can find the tool when cross compiling.

Assisted-by: TraeCode (GPT-5)
---
 pkgs/by-name/ca/catatonit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/catatonit/package.nix b/pkgs/by-name/ca/catatonit/package.nix
index 6b1827e827c7..03af1754594d 100644
--- a/pkgs/by-name/ca/catatonit/package.nix
+++ b/pkgs/by-name/ca/catatonit/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
   installCheckPhase = ''
-    readelf -d $out/bin/catatonit | grep 'There is no dynamic section in this file.'
+    ${stdenv.cc.targetPrefix}readelf -d $out/bin/catatonit | grep 'There is no dynamic section in this file.'
   '';
 
   passthru.tests = { inherit (nixosTests) podman; };
