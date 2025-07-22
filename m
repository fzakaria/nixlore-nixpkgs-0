From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/55] fetchdocker: constrain build cores
Date: Tue, 22 Jul 2025 00:26:26 +0000
Message-ID: <427277.patch.5afd25ae35cf@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/5afd25ae35cf4c60759e9e299295df710e940498
X-GitHub-Login: canberkkoc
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
