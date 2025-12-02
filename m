From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokey: 0.1.3 -> 0.2.0
Date: Tue, 02 Dec 2025 17:03:05 +0000
Message-ID: <467206.patch.522a5ceae962@nixpkgs.nixlore.dev>
In-Reply-To: <467206@nixpkgs.nixlore.dev>
References: <467206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467206/commits/522a5ceae962d83cea0165fe161dd8d889c90388
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokey/package.nix   |  8 +++-----
 pkgs/by-name/go/gokey/version.patch | 15 ---------------
 2 files changed, 3 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/go/gokey/version.patch

diff --git a/pkgs/by-name/go/gokey/package.nix b/pkgs/by-name/go/gokey/package.nix
index f1775c771227..ee5e6c2be92e 100644
--- a/pkgs/by-name/go/gokey/package.nix
+++ b/pkgs/by-name/go/gokey/package.nix
@@ -5,18 +5,16 @@
 }:
 buildGoModule rec {
   pname = "gokey";
-  version = "0.1.3";
-
-  patches = [ ./version.patch ];
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "gokey";
     tag = "v${version}";
-    hash = "sha256-pvtRSWq/vXlyUShb61aiDlis9AiQnrA2PWycr1Zw0og=";
+    hash = "sha256-tJ9nCHhKPrw7SRGsqAlo/tf3tBLF63+CevEXggZADlE=";
   };
 
-  vendorHash = "sha256-qlP2tI6QQMjxP59zaXgx4mX9IWSrOKWmme717wDaUEc=";
+  vendorHash = "sha256-Btac9Oi8efqRy+OH49Na3Y6RGehHEmGfvDo2/7EWPL4=";
 
   meta = with lib; {
     homepage = "https://github.com/cloudflare/gokey";
diff --git a/pkgs/by-name/go/gokey/version.patch b/pkgs/by-name/go/gokey/version.patch
deleted file mode 100644
index e52620da0fb6..000000000000
--- a/pkgs/by-name/go/gokey/version.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/go.mod b/go.mod
-index 50b6806..f23b2ec 100644
---- a/go.mod
-+++ b/go.mod
-@@ -1,8 +1,9 @@
- module github.com/cloudflare/gokey
- 
--go 1.13
-+go 1.17
- 
- require (
- 	golang.org/x/crypto v0.17.0
- 	golang.org/x/term v0.15.0
-+	golang.org/x/sys v0.15.0
- )
