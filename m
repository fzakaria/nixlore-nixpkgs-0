From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] radicle-httpd: fetch from seed.radicle.dev
Date: Mon, 23 Nov 2026 21:21:39 +0000
Message-ID: <592268.patch.6d1aa88c26e8@nixpkgs.nixlore.dev>
In-Reply-To: <592268@nixpkgs.nixlore.dev>
References: <592268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592268/commits/6d1aa88c26e889915414713be1adb617eddf56b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 645d1d8e5838c7c209e8c7628f8f301bc9453aab)
---
 pkgs/by-name/ra/radicle-httpd/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
index 78ce8ed76072..f30bc22fc045 100644
--- a/pkgs/by-name/ra/radicle-httpd/package.nix
+++ b/pkgs/by-name/ra/radicle-httpd/package.nix
@@ -22,8 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.RADICLE_HTTPD_VERSION = finalAttrs.version;
 
   src = fetchFromRadicle {
-    # seed.radicle.dev currently doesn't update its canonical release tags correctly
-    seed = "oak.radicle.garden";
+    seed = "seed.radicle.dev";
     repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
     tag = "releases/httpd/${finalAttrs.version}";
     nonConeMode = true;
