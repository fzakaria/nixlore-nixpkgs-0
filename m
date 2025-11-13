From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] notation: more granular excludedPackages
Date: Thu, 13 Nov 2025 15:04:36 +0000
Message-ID: <461273.patch.c79de89efa11@nixpkgs.nixlore.dev>
In-Reply-To: <461273@nixpkgs.nixlore.dev>
References: <461273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461273/commits/c79de89efa11d8546798f1edba6b8c5ce06fa557
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notation/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/notation/package.nix b/pkgs/by-name/no/notation/package.nix
index 6874459774c7..c765e172377b 100644
--- a/pkgs/by-name/no/notation/package.nix
+++ b/pkgs/by-name/no/notation/package.nix
@@ -25,7 +25,9 @@ buildGoModule (finalAttrs: {
   ];
 
   # This is a Go sub-module and cannot be built directly (e2e tests).
-  excludedPackages = [ "./test" ];
+  excludedPackages = [
+    "./test/e2e"
+  ];
 
   ldflags = [
     "-s"
