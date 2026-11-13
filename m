From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] radicle-httpd: fetch from seed.radicle.dev
Date: Fri, 13 Nov 2026 14:51:21 +0000
Message-ID: <587714.patch.645d1d8e5838@nixpkgs.nixlore.dev>
In-Reply-To: <587714@nixpkgs.nixlore.dev>
References: <587714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587714/commits/645d1d8e5838c7c209e8c7628f8f301bc9453aab
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-httpd/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
index 418390064939..4469a748aa84 100644
--- a/pkgs/by-name/ra/radicle-httpd/package.nix
+++ b/pkgs/by-name/ra/radicle-httpd/package.nix
@@ -26,8 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.RADICLE_HTTPD_VERSION = finalAttrs.version;
 
   src = fetchFromRadicle {
-    # seed.radicle.dev currently doesn't update its canonical release tags correctly
-    seed = "oak.radicle.garden";
+    seed = "seed.radicle.dev";
     repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
     tag = "releases/httpd/${finalAttrs.version}";
     nonConeMode = true;
