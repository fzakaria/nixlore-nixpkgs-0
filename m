From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] e-search: add gitMinimal to fetchPnpmDeps using nativeBuildInputs
Date: Thu, 18 Dec 2025 13:09:46 +0000
Message-ID: <472017.patch.ade4ff4b5cd6@nixpkgs.nixlore.dev>
In-Reply-To: <472017@nixpkgs.nixlore.dev>
References: <472017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472017/commits/ade4ff4b5cd6baf58385ff0dc75ad10e92923641
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchPnpmDeps now allows merging attributes like nativeBuildInputs
making workarounds like these obsolete.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 2e7e1615b412918ad76de6a96f9f6143d1507c0d)
---
 pkgs/by-name/e-/e-search/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/e-/e-search/package.nix b/pkgs/by-name/e-/e-search/package.nix
index 13ce01bbf89e..5931508b137f 100644
--- a/pkgs/by-name/e-/e-search/package.nix
+++ b/pkgs/by-name/e-/e-search/package.nix
@@ -65,11 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
+    nativeBuildInputs = [ gitMinimal ];
     pnpm = pnpm';
     fetcherVersion = 2;
-    prePnpmInstall = ''
-      export PATH=$PATH:${gitMinimal}/bin
-    '';
     hash = "sha256-wPwsFY7wvbE1LW5PMwMZKejELtqmdsYO2RVrEuOzdcg=";
   };
 
