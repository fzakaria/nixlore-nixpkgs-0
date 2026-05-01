From: "leigh capili" <leigh@null.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] fluxcd: use writableTmpDirAsHomeHook
Date: Fri, 01 May 2026 23:02:55 +0000
Message-ID: <515651.patch.3180bfcc6ba5@nixpkgs.nixlore.dev>
In-Reply-To: <515651@nixpkgs.nixlore.dev>
References: <515651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515651/commits/3180bfcc6ba5fcca6cad8ad721ab53575dd85de7
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 255249f73d6aef0a3eef8cf18cd19179e36ebf93)
---
 pkgs/by-name/fl/fluxcd/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
index e3f0dd3f7435..766ba74785ca 100644
--- a/pkgs/by-name/fl/fluxcd/package.nix
+++ b/pkgs/by-name/fl/fluxcd/package.nix
@@ -5,6 +5,7 @@
   installShellFiles,
   lib,
   stdenv,
+  writableTmpDirAsHomeHook,
 }:
 
 let
@@ -46,11 +47,11 @@ buildGoModule rec {
 
   subPackages = [ "cmd/flux" ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
   # Required to workaround test error:
   #   panic: mkdir /homeless-shelter: permission denied
-  env.HOME = "$TMPDIR";
-
-  nativeBuildInputs = [ installShellFiles ];
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   doInstallCheck = true;
   installCheckPhase = ''
