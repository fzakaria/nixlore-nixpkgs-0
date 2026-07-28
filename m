From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildah: avoid empty segment in PATH
Date: Tue, 28 Jul 2026 15:07:30 +0000
Message-ID: <546719.patch.f8d394a39eef@nixpkgs.nixlore.dev>
In-Reply-To: <546719@nixpkgs.nixlore.dev>
References: <546719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546719/commits/f8d394a39eefdc5cd401e41fa55778fc76b357e6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2a4da970ffbe0e853d7f8a9dd7a0d2834e64904f)
---
 pkgs/by-name/bu/buildah/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buildah/package.nix b/pkgs/by-name/bu/buildah/package.nix
index ff11b89b2182..a26c2e156307 100644
--- a/pkgs/by-name/bu/buildah/package.nix
+++ b/pkgs/by-name/bu/buildah/package.nix
@@ -73,6 +73,7 @@ runCommand buildah-unwrapped.name
     mkdir -p $out
     ln -s ${buildah-unwrapped}/share $out/share
     makeWrapper ${buildah-unwrapped}/bin/buildah $out/bin/buildah \
-      --set CONTAINERS_HELPER_BINARY_DIR ${helpersBin}/bin \
-      --prefix PATH : "${binPath}"
+      --set CONTAINERS_HELPER_BINARY_DIR ${helpersBin}/bin ${
+        lib.optionalString (binPath != "") "--prefix PATH : \"${binPath}\""
+      }
   ''
