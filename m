From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/38] fetchdocker: constrain build cores
Date: Wed, 06 May 2026 22:22:36 +0000
Message-ID: <517462.patch.cdb9e627e800@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/cdb9e627e800cd000c052d6d2054d414d89c4653
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdocker/generic-fetcher.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchdocker/generic-fetcher.nix b/pkgs/build-support/fetchdocker/generic-fetcher.nix
index 9d435231934e..aeca669a793f 100644
--- a/pkgs/build-support/fetchdocker/generic-fetcher.nix
+++ b/pkgs/build-support/fetchdocker/generic-fetcher.nix
@@ -83,7 +83,8 @@ stdenv.mkDerivation {
       ''${DOCKER_TOKEN:+--token "$DOCKER_TOKEN"} \
       ${layerDigestFlag} \
       "${repository}/${imageName}" \
-      "${tag}"
+      "${tag}" \
+      +RTS -N''${NIX_BUILD_CORES} -RTS
   '';
 
   buildInputs = [ haskellPackages.hocker ];
