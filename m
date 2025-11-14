From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildah: fix build
Date: Fri, 14 Nov 2025 21:01:01 +0000
Message-ID: <461705.patch.dfb4595e564f@nixpkgs.nixlore.dev>
In-Reply-To: <461705@nixpkgs.nixlore.dev>
References: <461705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461705/commits/dfb4595e564f0877f5e5e5c71efb55252da2cbaa
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quote $PATH suffix to avoid errors
---
 pkgs/by-name/bu/buildah/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/buildah/package.nix b/pkgs/by-name/bu/buildah/package.nix
index 12fd33a51480..ff11b89b2182 100644
--- a/pkgs/by-name/bu/buildah/package.nix
+++ b/pkgs/by-name/bu/buildah/package.nix
@@ -74,5 +74,5 @@ runCommand buildah-unwrapped.name
     ln -s ${buildah-unwrapped}/share $out/share
     makeWrapper ${buildah-unwrapped}/bin/buildah $out/bin/buildah \
       --set CONTAINERS_HELPER_BINARY_DIR ${helpersBin}/bin \
-      --prefix PATH : ${binPath}
+      --prefix PATH : "${binPath}"
   ''
