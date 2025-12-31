From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gorm-gentool: fix go 1.25 build error by explicitly using buildGo124Module
Date: Wed, 31 Dec 2025 17:25:27 +0000
Message-ID: <475679.patch.5da6bcc4e2fa@nixpkgs.nixlore.dev>
In-Reply-To: <475679@nixpkgs.nixlore.dev>
References: <475679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475679/commits/5da6bcc4e2fa1bf74122bc4e68e267b1975a3954
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gorm-gentool/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gorm-gentool/package.nix b/pkgs/by-name/go/gorm-gentool/package.nix
index 4a0e315c77c6..3ec1eb2a3936 100644
--- a/pkgs/by-name/go/gorm-gentool/package.nix
+++ b/pkgs/by-name/go/gorm-gentool/package.nix
@@ -1,9 +1,12 @@
 {
   lib,
-  buildGoModule,
+  # Build fails with Go 1.25, with the following error:
+  # 'vendor/golang.org/x/tools/internal/tokeninternal/tokeninternal.go:64:9: invalid array length -delta * delta (constant -256 of type int64)'
+  # Wait for upstream to update their vendored dependencies before unpinning.
+  buildGo124Module,
   fetchFromGitHub,
 }:
-buildGoModule rec {
+buildGo124Module rec {
   pname = "gorm-gentool";
   version = "0.0.1";
 
