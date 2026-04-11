From: "Lazaro O'Farrill" <lazaroofarrill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotools: 0.34.0 -> 0.44.0
Date: Sat, 11 Apr 2026 14:16:59 +0000
Message-ID: <508985.patch.7ce2f6105f78@nixpkgs.nixlore.dev>
In-Reply-To: <508985@nixpkgs.nixlore.dev>
References: <508985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508985/commits/7ce2f6105f78710630cfef8929c273b9cfc0daef
X-GitHub-Login: lazaroofarrill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lazaro O'Farrill <lazaroofarrill@gmail.com>
---
 pkgs/by-name/go/gotools/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/gotools/package.nix b/pkgs/by-name/go/gotools/package.nix
index 74392d52e6eb..cce11d7f736d 100644
--- a/pkgs/by-name/go/gotools/package.nix
+++ b/pkgs/by-name/go/gotools/package.nix
@@ -8,20 +8,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "gotools";
-  version = "0.34.0";
+  version = "0.44.0";
 
   # using GitHub instead of https://go.googlesource.com/tools because Gitiles UI is too basic to browse
   src = fetchFromGitHub {
     owner = "golang";
     repo = "tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C+P2JoD4NzSAkAQuA20bVrfLZrMHXekvXn8KPOM5Nj4=";
+    hash = "sha256-F9DyZAZdrKCrCIB6FZP0KrOwPNRLk0ZQoNMHGMHd0UY=";
   };
 
   allowGoReference = true;
   doCheck = false;
 
-  vendorHash = "sha256-UZNYHx5y+kRp3AJq6s4Wy+k789GDG7FBTSzCTorVjgg=";
+  vendorHash = "sha256-HpWkPsRJ0vCqJi9LoZcVbzeoPQ2B9ftZwuS1r47W7Sc=";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -29,8 +29,6 @@ buildGoModule (finalAttrs: {
     # The gopls folder contains a Go submodule which causes a build failure
     # and lives in its own package named gopls.
     rm -r gopls
-    # cmd/auth folder is similar and is scheduled to be removed https://github.com/golang/go/issues/70872
-    rm -r cmd/auth
   '';
 
   # Set GOTOOLDIR for derivations adding this to buildInputs
