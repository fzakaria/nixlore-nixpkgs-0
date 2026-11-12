From: "Alessio Caiazza" <code.git@caiazza.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-explorer: fetch from oak.radicle.garden
Date: Thu, 12 Nov 2026 09:14:56 +0000
Message-ID: <587075.patch.f6d409f08482@nixpkgs.nixlore.dev>
In-Reply-To: <587075@nixpkgs.nixlore.dev>
References: <587075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587075/commits/f6d409f08482c720603e6d69e2ed68d78d803a1c
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seed.radicle.dev returns HTTP 500 for the repository, so fetching
the source fails:

  fatal: unable to access
  'https://seed.radicle.dev/z4V1sjrXqjvFdnCUbxPFqd5p4DtH5.git/':
  The requested URL returned error: 500

oak.radicle.garden is another seed that hosts the same repository.
The revision is unchanged, so the source hash stays the same.
---
 pkgs/by-name/ra/radicle-explorer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/radicle-explorer/package.nix b/pkgs/by-name/ra/radicle-explorer/package.nix
index c01897fe2c91..9761061bc74c 100644
--- a/pkgs/by-name/ra/radicle-explorer/package.nix
+++ b/pkgs/by-name/ra/radicle-explorer/package.nix
@@ -13,7 +13,7 @@ buildNpmPackage (finalAttrs: {
   version = "0-unstable-2026-11-09";
 
   src = fetchFromRadicle {
-    seed = "seed.radicle.dev";
+    seed = "oak.radicle.garden";
     repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
     rev = "11cf896b903fafc8ff860f8547394d98664ecd99";
     nonConeMode = true;
