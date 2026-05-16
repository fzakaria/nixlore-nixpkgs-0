From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] locate-dominating-file: fix with `strictDeps = true`
Date: Sat, 16 May 2026 16:17:10 +0000
Message-ID: <521001.patch.ea7a8c3fe96e@nixpkgs.nixlore.dev>
In-Reply-To: <521001@nixpkgs.nixlore.dev>
References: <521001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521001/commits/ea7a8c3fe96efa95784b1e2d39646f9e9970e811
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/locate-dominating-file/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/locate-dominating-file/package.nix b/pkgs/by-name/lo/locate-dominating-file/package.nix
index d5bbca6851dd..0cda2a27663e 100644
--- a/pkgs/by-name/lo/locate-dominating-file/package.nix
+++ b/pkgs/by-name/lo/locate-dominating-file/package.nix
@@ -31,7 +31,8 @@ resholve.mkDerivation {
     coreutils
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
+    getopt
     (bats.withLibraries (p: [
       p.bats-support
       p.bats-assert
