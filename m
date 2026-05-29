From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libmowgli: fast-forward to latest commit
Date: Fri, 29 May 2026 22:07:38 +0000
Message-ID: <525737.patch.7de9db868dc5@nixpkgs.nixlore.dev>
In-Reply-To: <525737@nixpkgs.nixlore.dev>
References: <525737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525737/commits/7de9db868dc58ee090c053d170a3804956b2c101
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Atheme/libmowgli are not doing release any more.
---
 pkgs/by-name/li/libmowgli/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libmowgli/package.nix b/pkgs/by-name/li/libmowgli/package.nix
index 75a4bf2476d2..91904bdfd343 100644
--- a/pkgs/by-name/li/libmowgli/package.nix
+++ b/pkgs/by-name/li/libmowgli/package.nix
@@ -2,17 +2,22 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmowgli";
-  version = "2.1.3";
+  version = "2.1.3-unstable-2024-04-01";
 
   src = fetchFromGitHub {
     owner = "atheme";
     repo = "libmowgli-2";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-jlw6ixMoIdIjmQ86N+KN+Gez218sw894POkcCYnT0s0=";
+    rev = "878f7e931b55d36e2e1b27807f7a620cbb0577d8";
+    hash = "sha256-Ik0GDsC0vEFNW/s10u+kNubqVh95ZqXb2I5W9iyU1z4=";
+  };
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
   };
 
   meta = {
