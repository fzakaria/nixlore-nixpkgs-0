From: "Ivan Marton" <ivan.marton@onekey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] makeself: 2.4.5 -> 2.5.0
Date: Fri, 29 Aug 2025 14:09:25 +0000
Message-ID: <438276.patch.26e4c50a37a0@nixpkgs.nixlore.dev>
In-Reply-To: <438276@nixpkgs.nixlore.dev>
References: <438276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438276/commits/26e4c50a37a0d065ce9de291a91665359907d1a3
X-GitHub-Login: martonivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump Makeself version from 2.4.5 to 2.5.0
https://github.com/megastep/makeself/releases/tag/release-2.5.0

The new version removes the makeself.lsm file, so we also do not attempt to
place it in the share directory anymore.
---
 pkgs/by-name/ma/makeself/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/makeself/package.nix b/pkgs/by-name/ma/makeself/package.nix
index 4f8292e24c15..14336616f804 100644
--- a/pkgs/by-name/ma/makeself/package.nix
+++ b/pkgs/by-name/ma/makeself/package.nix
@@ -9,7 +9,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2.4.5";
+  version = "2.5.0";
   pname = "makeself";
 
   src = fetchFromGitHub {
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     repo = "makeself";
     tag = "release-${version}";
     fetchSubmodules = true;
-    hash = "sha256-15lUtErGsbXF2Gn0f0rvA18mMuVMmkKrGO2poeYZU9g=";
+    hash = "sha256-QPisihCGnzG9gaZyb/bUroWdPAoC2GdQiz1tSkoScjs=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     runHook preInstall
     installManPage makeself.1
     install -Dm555 makeself.sh $out/bin/makeself
-    install -Dm444 -t ${sharePath}/ makeself.lsm README.md makeself-header.sh
+    install -Dm444 -t ${sharePath}/ README.md makeself-header.sh
     runHook postInstall
   '';
 
