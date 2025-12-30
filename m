From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "ncps: workaround older Go version in the master branch"
Date: Tue, 30 Dec 2025 19:43:08 +0000
Message-ID: <475388.patch.87f0a39221bb@nixpkgs.nixlore.dev>
In-Reply-To: <475388@nixpkgs.nixlore.dev>
References: <475388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475388/commits/87f0a39221bb275d6ac633a4054f3edad77cbe75
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4ea7a7dc507483f76dd8af1bc73f06c74e4c1206.
---
 pkgs/by-name/nc/ncps/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index 0bf753a556b1..32f0c134cfb0 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -3,7 +3,6 @@
   curl,
   dbmate,
   fetchFromGitHub,
-  go,
   lib,
   minio,
   minio-client,
@@ -26,14 +25,6 @@ let
       "-X github.com/kalbasit/ncps/cmd.Version=v${finalAttrs.version}"
     ];
 
-    # XXX: ncps is built with Go 1.25.5 that is available in release-25.11 but
-    # master is currently still using 1.25.4 (update waiting in the
-    # staging/staging-next branches.) This is a workaround for this issue and
-    # will automatically becomes no-op once Go is updated.
-    preBuild = lib.optionalString (go.version == "1.25.4") ''
-      sed -e 's:go 1.25.5:go 1.25.4:g' -i go.mod
-    '';
-
     vendorHash = "sha256-3YPKlz7+x7nYCqKmOroaiUyZGKIQMGFxcNyPnrA9Tio=";
 
     doCheck = true;
