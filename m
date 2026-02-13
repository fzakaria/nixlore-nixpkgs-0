From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/28] gorm-gentool: 0.0.1 -> 0.0.2, use buildGoModule
Date: Fri, 13 Feb 2026 15:48:13 +0000
Message-ID: <490142.patch.8904716dd2f1@nixpkgs.nixlore.dev>
In-Reply-To: <490142@nixpkgs.nixlore.dev>
References: <490142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490142/commits/8904716dd2f1baf50da9c5cb37951c3cdcac5d32
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previously used Go version is end-of-life.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/go/gorm-gentool/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/go/gorm-gentool/package.nix b/pkgs/by-name/go/gorm-gentool/package.nix
index 3ec1eb2a3936..080cf343690a 100644
--- a/pkgs/by-name/go/gorm-gentool/package.nix
+++ b/pkgs/by-name/go/gorm-gentool/package.nix
@@ -1,26 +1,23 @@
 {
   lib,
-  # Build fails with Go 1.25, with the following error:
-  # 'vendor/golang.org/x/tools/internal/tokeninternal/tokeninternal.go:64:9: invalid array length -delta * delta (constant -256 of type int64)'
-  # Wait for upstream to update their vendored dependencies before unpinning.
-  buildGo124Module,
+  buildGoModule,
   fetchFromGitHub,
 }:
-buildGo124Module rec {
+buildGoModule rec {
   pname = "gorm-gentool";
-  version = "0.0.1";
+  version = "0.0.2";
 
   src = fetchFromGitHub {
     owner = "go-gorm";
     repo = "gen";
     rev = "tools/gentool/v${version}";
-    hash = "sha256-JOecNYEIL8vbc7znkKbaSrTkGyAva3ZzKzxducDtTx0=";
+    hash = "sha256-8xuprFktGflx/5BR3Sbzx/MWerSp57q2Ky2Yn5P6Y28=";
   };
 
   modRoot = "tools/gentool";
 
   proxyVendor = true;
-  vendorHash = "sha256-8xUJcsZuZ1KpFDM1AMTRggl7A7C/YaXYDzRKNFKE+ww=";
+  vendorHash = "sha256-0VU+zGQb6Ob9V2zOsUO5+ObUFdQO26236Ei2/TqjTBs=";
 
   meta = {
     homepage = "https://github.com/go-gorm/gen";
