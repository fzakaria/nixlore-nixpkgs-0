From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildah: avoid empty segment in PATH
Date: Sat, 25 Jul 2026 13:03:45 +0000
Message-ID: <545600.patch.2a4da970ffbe@nixpkgs.nixlore.dev>
In-Reply-To: <545600@nixpkgs.nixlore.dev>
References: <545600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545600/commits/2a4da970ffbe0e853d7f8a9dd7a0d2834e64904f
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
