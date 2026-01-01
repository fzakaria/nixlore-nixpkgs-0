From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish: Revert "disable checks on darwin"
Date: Thu, 01 Jan 2026 19:37:58 +0000
Message-ID: <476001.patch.b9afe6633c5a@nixpkgs.nixlore.dev>
In-Reply-To: <476001@nixpkgs.nixlore.dev>
References: <476001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476001/commits/b9afe6633c5ac1a5a39629aaf4c188a8f2d7e558
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index eb8748075079..54abd42ec579 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -341,8 +341,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) man-db;
 
-  # disable darwin pending https://github.com/NixOS/nixpkgs/pull/462090 getting through staging
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  doCheck = true;
 
   nativeCheckInputs = [
     coreutils
