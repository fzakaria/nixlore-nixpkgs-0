From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goconvey: fix go 1.25 build error by explicitly using buildGo124Module
Date: Wed, 31 Dec 2025 17:17:34 +0000
Message-ID: <475675.patch.944e3306dff2@nixpkgs.nixlore.dev>
In-Reply-To: <475675@nixpkgs.nixlore.dev>
References: <475675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475675/commits/944e3306dff2641f631049a4ab1a0bfe1faeda06
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goconvey/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goconvey/package.nix b/pkgs/by-name/go/goconvey/package.nix
index f30afb956c40..8b2d69f3bbf4 100644
--- a/pkgs/by-name/go/goconvey/package.nix
+++ b/pkgs/by-name/go/goconvey/package.nix
@@ -1,10 +1,13 @@
 {
   lib,
-  buildGoModule,
   fetchFromGitHub,
+  # Build fails with Go 1.25, with the following error:
+  # 'vendor/golang.org/x/tools/internal/tokeninternal/tokeninternal.go:64:9: invalid array length -delta * delta (constant -256 of type int64)'
+  # Wait for upstream to update their vendored dependencies before unpinning.
+  buildGo124Module,
 }:
 
-buildGoModule {
+buildGo124Module {
   pname = "goconvey";
   version = "1.8.1-unstable-2024-03-06";
 
