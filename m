From: "sbe-famly" <sbe-famly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kustomize-sops: fix typo in symlink path
Date: Fri, 19 Dec 2025 09:33:07 +0000
Message-ID: <472324.patch.7403bb9423ad@nixpkgs.nixlore.dev>
In-Reply-To: <472324@nixpkgs.nixlore.dev>
References: <472324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472324/commits/7403bb9423adab060f170585b7ad8e60efb3a09d
X-GitHub-Login: sbe-famly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed incorrect variable name $ous -> $out in installPhase
that prevented proper symlink creation.
---
 pkgs/development/tools/kustomize/kustomize-sops.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/kustomize/kustomize-sops.nix b/pkgs/development/tools/kustomize/kustomize-sops.nix
index 3bee0bbecb2a..c5da968ac230 100644
--- a/pkgs/development/tools/kustomize/kustomize-sops.nix
+++ b/pkgs/development/tools/kustomize/kustomize-sops.nix
@@ -23,7 +23,7 @@ buildGoModule rec {
     mkdir -p $out/lib/viaduct.ai/v1/ksops-exec/
     mv $GOPATH/bin/kustomize-sops $out/bin/ksops
     ln -s $out/bin/ksops $out/lib/viaduct.ai/v1/ksops-exec/ksops-exec
-    ln -s $ous/bin/ksops $out/lib/viaduct.ai/v1/ksops/ksops
+    ln -s $out/bin/ksops $out/lib/viaduct.ai/v1/ksops/ksops
   '';
 
   # Tests are broken in a nix environment
