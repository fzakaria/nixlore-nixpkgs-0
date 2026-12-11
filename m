From: "hensoko" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bats: use finalAttrs to access version for builds with additional libraries
Date: Fri, 11 Dec 2026 03:46:36 +0000
Message-ID: <600610.patch.b2d1daf6549a@nixpkgs.nixlore.dev>
In-Reply-To: <600610@nixpkgs.nixlore.dev>
References: <600610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600610/commits/b2d1daf6549aa1b296530be49fdaeda055f284c1
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bats/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bats/package.nix b/pkgs/by-name/ba/bats/package.nix
index b3f58b58499d..87258e86e4c4 100644
--- a/pkgs/by-name/ba/bats/package.nix
+++ b/pkgs/by-name/ba/bats/package.nix
@@ -137,7 +137,7 @@ resholve.mkDerivation (finalAttrs: {
   passthru.withLibraries =
     selector:
     symlinkJoin {
-      name = "bats-with-libraries-${bats.version}";
+      name = "bats-with-libraries-${finalAttrs.version}";
 
       paths = [
         bats
