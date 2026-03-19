From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bodyclose: fix build
Date: Thu, 19 Mar 2026 01:13:34 +0000
Message-ID: <501192.patch.5b1d1979d391@nixpkgs.nixlore.dev>
In-Reply-To: <501192@nixpkgs.nixlore.dev>
References: <501192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501192/commits/5b1d1979d3913e2e7d67f83e10dcbb737099f52e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bodyclose/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bodyclose/package.nix b/pkgs/by-name/bo/bodyclose/package.nix
index cdf353e7b586..32a8df78d8e3 100644
--- a/pkgs/by-name/bo/bodyclose/package.nix
+++ b/pkgs/by-name/bo/bodyclose/package.nix
@@ -1,11 +1,14 @@
 {
   lib,
-  buildGoModule,
+  # Build fails with Go 1.25, with the following error:
+  # 'vendor/golang.org/x/tools/internal/tokeninternal/tokeninternal.go:64:9: invalid array length -delta * delta (constant -256 of type int64)'
+  # Wait for upstream to update their vendored dependencies before unpinning.
+  buildGo124Module,
   fetchFromGitHub,
   unstableGitUpdater,
 }:
 
-buildGoModule {
+buildGo124Module {
   pname = "bodyclose";
   version = "0-unstable-2024-12-22";
 
