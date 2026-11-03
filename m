From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] substudy: enable structuredAttrs
Date: Tue, 03 Nov 2026 00:11:58 +0000
Message-ID: <582481.patch.132c0acfb405@nixpkgs.nixlore.dev>
In-Reply-To: <582481@nixpkgs.nixlore.dev>
References: <582481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582481/commits/132c0acfb4052c04315f1f214f665bd58870e476
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/substudy/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/substudy/package.nix b/pkgs/by-name/su/substudy/package.nix
index 62f88456c03b..4abc9cbe8711 100644
--- a/pkgs/by-name/su/substudy/package.nix
+++ b/pkgs/by-name/su/substudy/package.nix
@@ -12,6 +12,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "substudy";
   version = "0.6.10";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "emk";
     repo = "subtitles-rs";
@@ -28,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  cargoBuildFlags = [ "-p substudy" ];
+  cargoBuildFlags = [ "--package=substudy" ];
 
   checkFlags = [
     # flaky: relies on sqlite ms timestamps differing across 3 quick inserts
